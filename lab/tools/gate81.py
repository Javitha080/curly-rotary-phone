"""gate81 -- identify ingest helpers: 0x1000045d0 (10x), 0x100346034,
0x100346014, 0x100348b64 (from 0x1003413b8 census). Resolve import stubs /
enclosing fns and dump heads. Also dump the ENTRY dispatch of site-C callee
(0x1001a7e88 first braa target via table constancy, gate74-style).

Evidence: lab/disasm/ingest_helpers.asm + lab/logs/gate81-out.txt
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


def cstr(va: int, n: int = 140) -> str:
    try:
        o = m.vm_to_off(va)
        e = data.index(b"\x00", o)
        s = data[o:e][:n].decode("utf-8", "replace")
        return s if all(32 <= ord(c) < 127 for c in s) else ""
    except Exception:  # noqa: BLE001
        return ""


def stub_name(tva: int) -> str | None:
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
                base = ins.op_str.split("[")[1].split(",")[0].strip()
                if base in regs and "#0x" in ins.op_str:
                    imm = int(ins.op_str.split("#")[1].split("]")[0], 16)
                    nm = fixups_got.get(regs[base] + imm)
                    if nm:
                        return nm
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
            nm = stub_name(tt)
            note = f"  ; -> {nm}" if nm else f"  ; -> {hex(tt)}"
        elif ins.mnemonic in ("b", "b.eq", "b.ne", "b.gt", "b.lt", "b.hs", "b.lo",
                              "b.le", "b.ge", "cbz", "cbnz"):
            try:
                note = f"  ; -> {int(ins.op_str.split('#')[-1], 16):#x}"
            except Exception:  # noqa: BLE001
                pass
        rows.append(f"{hex(va)}: {ins.mnemonic:8s} {ins.op_str}{note}")
        va += 4
    return rows


asm: list[str] = ["# ingest helpers"]

# (a) identify each helper: import stub? enclosing fn?
for h in (0x1000045D0, 0x100346034, 0x100346014, 0x100348B64, 0x100348F3C,
          0x100341AA4, 0x100348168):
    # is it a dyld stub (adrp x17/add/ldr x16/braa)?
    o = m.vm_to_off(h)
    ins4 = []
    if o is not None:
        for k in range(4):
            i = next(iter(md.disasm(data[o + 4 * k:o + 4 * k + 4], h + 4 * k)), None)
            if i:
                ins4.append(f"{i.mnemonic} {i.op_str}")
    fn = enclosing_fn(h)
    nm = stub_name(h)
    L.append(f"[1] {hex(h)} stub={nm} encfn={hex(fn)} head={' | '.join(ins4)}")
    if nm is None and fn == h:
        # maybe an import stub by pattern: adrp x17 / add x17 / ldr x16 / braa x16,x17
        if ins4 and ins4[0].startswith("adrp"):
            L.append(f"      raw: {ins4}")

# dump heads of the non-stub helpers
for h, n in ((0x100346034, 80), (0x100346014, 80), (0x100348B64, 120),
             (0x100341AA4, 80), (0x100348168, 80)):
    w = disasm_window(h, n, f"helper {hex(h)}")
    asm += w
    L.append(f"[2] helper {hex(h)}: {len(w)} rows, bls="
             + str([r.split('; ->')[-1].strip() for r in w if ': bl ' in r][:12]))

# (b) site-C entry dispatch: gate74-style S-box constancy for the braa at
# 0x1001a7f80: index = w17 computed earlier -- find the S-box tables used
# just before 0x1001a7f7c (adrp 0x1003e3000 +0xfb0 = table base).
# Instead: dump0x1001a7e88..0x1001a7f90 with full annotations (entry logic).
w = disasm_window(0x1001A7E88, 90, "site-C entry + first dispatch")
asm += w
L.append(f"[3] site-C entry {len(w)} rows")

out1 = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm\ingest_helpers.asm")
out1.write_text("\n".join(asm), encoding="utf-8", errors="replace")
L.append(f"[4] wrote {len(asm)} rows -> {out1.name}")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate81-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:500])
