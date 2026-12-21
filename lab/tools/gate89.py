"""gate89 -- trace the verify chain upward from the wrapper.

1. raw strings at 0x1003b36d3..0x1003b36f3 (algorithm OIDs)
2. dump enclosing fn of 0x100344da0 (=0x1003446dc?) head + args
3. bl xrefs to 0x1003446dc and to enclosing fn of 0x1003486d4
4. dump enclosing fn of 0x1003486d4 head
5. for each caller found: are they in the FSM/dispatch region (0x1001xxxx
   site-C callee) or reachable from it?

Evidence: lab/disasm/caller89.asm + lab/logs/gate89-out.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import capstone  # noqa: E402
import fixups  # noqa: E402
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True
L: list[str] = []
fixups_got = dict(fixups.got_binds())

TEXT = next(s for s in m.segments
            if (s.get("segname") or s.get("name")) == "__TEXT")
TSTART, TEND = TEXT["vmaddr"], TEXT["vmaddr"] + TEXT["filesize"]


def stub_got(tva: int) -> str | None:
    try:
        regs: dict[str, int] = {}
        for k in range(4):
            va = tva + 4 * k
            o = m.vm_to_off(va)
            if o is None:
                return None
            ins = next(iter(md.disasm(data[o:o + 4], va)), None)
            if ins is None:
                return None
            ops = [x.strip() for x in ins.op_str.split(",")]
            if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
                regs[ops[0]] = int(ops[1][1:], 16)
            elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                    and ops[0] in regs and ops[1] in regs:
                regs[ops[0]] = regs[ops[1]] + int(ops[2][1:], 16)
            elif ins.mnemonic == "ldr" and "[" in ins.op_str:
                base = ins.op_str.split("[")[1].split(",")[0].strip().rstrip("]")
                if base in regs:
                    g = regs[base]
                    if "#0x" in ins.op_str:
                        g += int(ins.op_str.split("#")[1].split("]")[0], 16)
                    nm = fixups_got.get(g)
                    if nm:
                        return nm
        return None
    except Exception:  # noqa: BLE001
        return None


def cstr(va: int, n: int = 140) -> str:
    try:
        o = m.vm_to_off(va)
        e = data.index(b"\x00", o)
        s = data[o:e][:n].decode("utf-8", "replace")
        return s if all(32 <= ord(c) < 127 for c in s) else ""
    except Exception:  # noqa: BLE001
        return ""


def enclosing_fn(va: int) -> int:
    for a in range(va, max(TSTART, va - 0x20000), -4):
        o = m.vm_to_off(a)
        if o is None:
            break
        w = struct.unpack_from("<I", data, o)[0]
        if w in (0xD503233F, 0xD503237F):
            return a
    return va


def bl_xrefs(target: int) -> list[int]:
    xs = []
    va = TSTART
    while va < TEND:
        o = m.vm_to_off(va)
        if o is None:
            va += 4
            continue
        w = struct.unpack_from("<I", data, o)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm = w & 0x3FFFFFF
            if imm & 0x2000000:
                imm -= 0x4000000
            if va + imm * 4 == target:
                xs.append(va)
        va += 4
    return xs


# (1) OID strings
o = m.vm_to_off(0x1003B36D3)
raw = data[o:o + 48]
L.append(f"[1] raw @0x1003b36d3 = {raw!r}")

# (2)(4) heads
f1 = enclosing_fn(0x100344DA0)
f2 = enclosing_fn(0x1003486D4)
L.append(f"[2] fn containing 0x100344da0 = {hex(f1)}")
L.append(f"[4] fn containing 0x1003486d4 = {hex(f2)}")

asm: list[str] = ["# caller89"]


def dump(start: int, n: int, tag: str) -> list[str]:
    rows = [f"## {tag} @ {hex(start)}"]
    adrp: dict[str, int] = {}
    va = start
    for _ in range(n):
        o2 = m.vm_to_off(va)
        if o2 is None or o2 + 4 > len(data):
            break
        ins = next(iter(md.disasm(data[o2:o2 + 4], va)), None)
        if ins is None:
            va += 4
            continue
        note = ""
        ops = [x.strip() for x in ins.op_str.split(",")]
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp:
            page = adrp[ops[0]] + int(ops[2][1:], 16)
            s = cstr(page)
            note = f"  ; STR '{s}'" if s else f"  ; ptr {hex(page)}"
        elif ins.mnemonic == "bl":
            tt = int(ins.op_str.lstrip("#"), 16)
            nm = stub_got(tt)
            note = f"  ; -> {nm}" if nm else f"  ; -> {hex(tt)}"
        elif ins.mnemonic in ("braa", "blraa", "braaz", "blraaz", "br", "blr"):
            note = "  ; *** PAC-INDIRECT ***"
        elif ins.mnemonic in ("b", "b.eq", "b.ne", "b.gt", "b.lt", "b.hs", "b.lo",
                              "b.le", "b.ge", "cbz", "cbnz"):
            try:
                note = f"  ; -> {int(ins.op_str.split('#')[-1], 16):#x}"
            except Exception:  # noqa: BLE001
                pass
        rows.append(f"{hex(va)}: {ins.mnemonic:8s} {ins.op_str}{note}")
        va += 4
    return rows


for f in (f1, f2):
    w = dump(f, 150, f"fn {hex(f)}")
    asm += w
    bls = [r.split("; ->")[-1].strip() for r in w if ": bl " in r]
    from collections import Counter
    L.append(f"[dump] {hex(f)}: {len(w)} rows bls={dict(Counter(bls))}")

# (3) xrefs
for f in (f1, f2, 0x10034841C):
    xs = bl_xrefs(f)
    L.append(f"[3] bl xrefs to {hex(f)}: {[hex(x) for x in xs]}")

out1 = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm\caller89.asm")
out1.write_text("\n".join(asm), encoding="utf-8", errors="replace")
L.append(f"[5] wrote {len(asm)} rows -> {out1.name}")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate89-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:400])
