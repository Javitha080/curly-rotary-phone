"""gate78 -- dump the undumped tail of verify fn 0x1001ef8b8.

gate75's window ended at 0x1001efeb8 but two direct branches leave it:
  line 160: b #0x1001f0004   line 260: b #0x1001efff8
The tail holds the rest of the OLLVM FSM -- most likely where x1 (data) /
x3 (sig) are consumed and where the actual crypto happens (head bl census
was empty).  Dump 0x1001efe b8..next-pacibsp with annotations, flag every
insn touching x1/x3, census the bls.

Evidence: lab/disasm/mbdz_tail.asm + lab/logs/gate78-out.txt
"""
from __future__ import annotations

import pathlib
import re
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

START = 0x1001EFEB8
HARDEND = 0x1001F0600
fixups_got = dict(fixups.got_binds())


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


# find function end: first pacibsp/paciasp after 0x1001f0004
END = HARDEND
va = 0x1001F0004
while va < HARDEND + 0x4000:
    o = m.vm_to_off(va)
    if o is None:
        break
    w = struct.unpack_from("<I", data, o)[0]
    if w in (0xD503233F, 0xD503237F):
        END = va
        break
    va += 4
L.append(f"[0] tail {hex(START)}..{hex(END)} (next pac head)")

rows: list[str] = []
adrp: dict[str, int] = {}
bls: dict[str, int] = {}
arg_lines: list[str] = []
va = START
while va < END:
    o = m.vm_to_off(va)
    if o is None or o + 4 > len(data):
        va += 4
        continue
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
        key = nm or hex(tt)
        bls[key] = bls.get(key, 0) + 1
        note = f"  ; -> {key}"
    elif ins.mnemonic in ("b", "b.eq", "b.ne", "b.gt", "b.lt", "b.hs", "b.lo",
                          "b.le", "b.ge", "cbz", "cbnz"):
        try:
            t = int(ins.op_str.split("#")[-1], 16)
            note = f"  ; -> {hex(t)}"
        except Exception:  # noqa: BLE001
            pass
    line = f"{hex(va)}: {ins.mnemonic:8s} {ins.op_str}{note}"
    rows.append(line)
    # flag consumption of the raw args x1 (data) / x3 (sig) -- exact reg tokens
    if ins.mnemonic != "nop" and re.search(r"\b(?:x|w)(?:1|3)\b", ins.op_str):
        arg_lines.append(line)
    if ins.mnemonic == "ret":
        rows.append(f"{hex(va)}: --- ret (function end) ---")
        break
    va += 4

asm = [f"# verify-fn tail  {hex(START)}..{hex(END)}"] + rows
out_asm = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm\mbdz_tail.asm")
out_asm.write_text("\n".join(asm), encoding="utf-8", errors="replace")
L.append(f"[1] wrote {len(rows)} insns -> {out_asm.name}")

L.append("[2] bl census in tail:")
for k, v in sorted(bls.items(), key=lambda kv: -kv[1]):
    L.append(f"    {v:3d}  {k}")

L.append(f"[3] lines touching x1/x3 (data/sig args): {len(arg_lines)}")
for ln in arg_lines:
    L.append("    " + ln)

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate78-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:300])
