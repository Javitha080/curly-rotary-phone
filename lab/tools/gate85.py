"""gate85 -- resolve the verify call chain: FSM's single bl 0x10034e80c.

1. stub_got(0x10034e80c): is it an import thunk? which import?
2. if not: dump head of 0x10034e80c (enclosing fn) + its bl census
3. bl xrefs to 0x100342314 (ccec helper) and 0x100342038 (rsa helper) --
   who calls them, esp. anything in 0x1001xxxx / 0x10034xxxx FSM region
4. dump head of 0x100342314: where does the pubkey come from (x0 = ?)

Evidence: lab/disasm/chain85.asm + lab/logs/gate85-out.txt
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


def stub_got(tva: int) -> tuple[int, str] | None:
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
                    if "#0x" in ins.op_str:
                        imm = int(ins.op_str.split("#")[1].split("]")[0], 16)
                        g = regs[base] + imm
                    else:
                        g = regs[base]
                    nm = fixups_got.get(g)
                    if nm:
                        return g, nm
        return None
    except Exception:  # noqa: BLE001
        return None


def enclosing_fn(va: int) -> int:
    for a in range(va, max(TSTART, va - 0x8000), -4):
        o = m.vm_to_off(a)
        if o is None:
            break
        w = struct.unpack_from("<I", data, o)[0]
        if w in (0xD503233F, 0xD503237F):
            return a
    return va


def cstr(va: int, n: int = 140) -> str:
    try:
        o = m.vm_to_off(va)
        e = data.index(b"\x00", o)
        s = data[o:e][:n].decode("utf-8", "replace")
        return s if all(32 <= ord(c) < 127 for c in s) else ""
    except Exception:  # noqa: BLE001
        return ""


def disasm_window(start: int, n: int, tag: str) -> list[str]:
    rows = [f"## {tag} @ {hex(start)}"]
    adrp: dict[str, int] = {}
    va = start
    for _ in range(n):
        o = m.vm_to_off(va)
        if o is None or o + 4 > len(data):
            break
        ins = next(iter(md.disasm(data[o:o + 4], va)), None)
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
            sg = stub_got(tt)
            note = f"  ; -> {sg[1]}" if sg else f"  ; -> {hex(tt)}"
        elif ins.mnemonic in ("b", "b.eq", "b.ne", "b.gt", "b.lt", "b.hs", "b.lo",
                              "b.le", "b.ge", "cbz", "cbnz"):
            try:
                note = f"  ; -> {int(ins.op_str.split('#')[-1], 16):#x}"
            except Exception:  # noqa: BLE001
                pass
        rows.append(f"{hex(va)}: {ins.mnemonic:8s} {ins.op_str}{note}")
        va += 4
    return rows


# (1) what is 0x10034e80c?
sg = stub_got(0x10034E80C)
L.append(f"[1] stub_got(0x10034e80c) = {sg}")
fn80c = enclosing_fn(0x10034E80C)
L.append(f"    enclosing_fn = {hex(fn80c)}")

asm: list[str] = ["# chain85"]
w = disasm_window(0x10034E80C, 200, "FSM's single bl target")
asm += w
bls = [r.split("; ->")[-1].strip() for r in w if ": bl " in r]
L.append(f"[2] 0x10034e80c window: {len(w)} rows, bls={bls[:30]}")

# (3) xrefs to the ccec/rsa helpers
TARGETS = {0x100342314: "ccec-helper", 0x100342038: "rsa-helper",
           0x100342604: "ccec-helper2", 0x10034279c: "x962-helper"}
xrefs: dict[int, list[int]] = {t: [] for t in TARGETS}
va = TSTART
while va < TEND:
    o = m.vm_to_off(va)
    if o is None:
        va += 4
        continue
    w4 = struct.unpack_from("<I", data, o)[0]
    if (w4 & 0xFC000000) == 0x94000000:
        imm = w4 & 0x3FFFFFF
        if imm & 0x2000000:
            imm -= 0x4000000
        tgt = va + imm * 4
        if tgt in xrefs:
            xrefs[tgt].append(va)
    va += 4
for t, nm in TARGETS.items():
    L.append(f"[3] {nm} {hex(t)}: {len(xrefs[t])} bl xrefs")
    for s in xrefs[t]:
        L.append(f"      {hex(s)} encfn={hex(enclosing_fn(s))}")

# (4) dump ccec helper head
w = disasm_window(0x100342314, 220, "ccec verify helper")
asm += w
bls = [r.split("; ->")[-1].strip() for r in w if ": bl " in r]
from collections import Counter
L.append(f"[4] ccec-helper 0x100342314: {len(w)} rows, bls={dict(Counter(bls))}")

out1 = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm\chain85.asm")
out1.write_text("\n".join(asm), encoding="utf-8", errors="replace")
L.append(f"[5] wrote {len(asm)} rows -> {out1.name}")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate85-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:300])
