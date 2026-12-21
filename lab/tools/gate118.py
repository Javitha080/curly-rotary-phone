"""gate118 -- settle C-field fork statically.

[A] _create_baa_info around cmp x0,#0x41 @0x10031761c  (65 = 03||X||Y len)
[B] _validateSignerInfo around cmp x25,#0x41 @0x100344788
[C] reader hunt: ldr/ldp with #0x58 in validate FSM region
    0x1001ef8b8..0x1001f0528 (does FSM read key slot? from where?)
[D] writer hunt re-check: remaining candidates 0x10026cb54, 0x10027fde4
    -- dump 60 insns each, name them
[E] search non-island crypto cluster for cmp #0x55 (85) true-imm length checks
    and bl calls to import-ish fns right after a #0x41/#0x55 compare

Evidence: lab/logs/gate118-out.txt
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
fixups_got = dict(fixups.got_binds())

syms = []
p = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm"
    r"\syms-mad-24B156.txt")
for line in p.read_text(encoding="utf-8", errors="replace").splitlines():
    if "  " in line:
        a, n = line.split("  ", 1)
        try:
            syms.append((int(a, 16), n))
        except ValueError:
            pass
syms.sort()


def name_at(va: int) -> str:
    best = ("", 0)
    for d, n in syms:
        if d <= va and n:
            best = (n, d)
        elif d > va:
            break
    if best[0]:
        return f"{best[0]}+{hex(va - best[1])}" if va != best[1] else best[0]
    return "?"


def qword(va: int) -> int | None:
    o = m.vm_to_off(va)
    if o is None:
        return None
    return struct.unpack_from("<Q", data, o)[0]


def stub_got(tva: int) -> str | None:
    try:
        regs: dict[str, int] = {}
        for k in range(4):
            o = m.vm_to_off(tva + 4 * k)
            if o is None:
                return None
            ins = next(iter(md.disasm(data[o:o + 4], tva + 4 * k)), None)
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


def ann_bl(t: int) -> str:
    nm = stub_got(t)
    if nm:
        return nm
    return name_at(t)


def window(va: int, end: int, label: str) -> list[str]:
    out = [f"[{label}] {hex(va)}..{hex(end)}:"]
    cur = va
    adrp: dict[str, int] = {}
    while cur < end:
        o = m.vm_to_off(cur)
        if o is None:
            out.append(f"    {hex(cur)}: <gap>")
            cur += 4
            continue
        ins = next(iter(md.disasm(data[o:o + 4], cur)), None)
        if ins is None:
            out.append(f"    {hex(cur)}: .long")
            cur += 4
            continue
        ops = [x.strip() for x in ins.op_str.split(",")]
        note = ""
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp and ops[1] in adrp:
            adrp[ops[0]] = adrp[ops[1]] + int(ops[2][1:], 16)
        elif ins.mnemonic == "ldr" and "[" in ins.op_str:
            inner = ins.op_str.split("[")[1].split("]")[0]
            parts = [q2.strip() for q2 in inner.split(",")]
            if parts[0] in adrp:
                base = adrp[parts[0]]
                if len(parts) == 2 and parts[1].startswith("#0x"):
                    base += int(parts[1].lstrip("#"), 16)
                v = qword(base)
                if v is not None:
                    note = f"  ; [{hex(base)}] = {v:#x}"
                adrp.pop(ops[0], None)
            else:
                adrp.pop(ops[0], None)
        elif ins.mnemonic == "bl":
            try:
                t = int(ins.op_str.lstrip("#"), 16)
                note = f"  ; -> {hex(t)} {ann_bl(t)}"
            except ValueError:
                pass
        elif ins.mnemonic in ("str", "stp", "stur", "strb", "strh"):
            note += "  ; **STORE**"
        if "#0x58" in ins.op_str and ins.mnemonic.startswith("ldr"):
            note += "  <== KEY-SLOT-READ"
        out.append(f"    {hex(cur)}: {ins.mnemonic} {ins.op_str}{note}")
        cur += 4
    out.append("")
    return out


all_lines: list[str] = []

# [A] baa_info
all_lines += window(0x100317580, 0x1003176C0, "_create_baa_info around cmp#0x41")

# [B] validateSignerInfo
all_lines += window(0x100344700, 0x100344820, "_validateSignerInfo around cmp#0x41")

# [C] FSM key-slot reads
L.append("[C] KEY-SLOT-READ (#0x58 ldr) in validate FSM 0x1001ef8b8..0x1001f0528:")
cur = 0x1001EF8B8
reads = []
while cur < 0x1001F0528:
    o = m.vm_to_off(cur)
    if o is None:
        cur += 4
        continue
    for ins in md.disasm(data[o:o + 0x4000], cur):
        if ins.mnemonic.startswith("ldr") and re.search(r"#0x58(?![0-9a-f])",
                                                        ins.op_str):
            reads.append((ins.address, f"{ins.mnemonic} {ins.op_str}"))
        if ins.address >= 0x1001F0528:
            break
    cur += 0x4000
if reads:
    for va, txt in reads:
        L.append(f"    {hex(va)}: {txt}   ; {name_at(va)}")
else:
    L.append("    (none -- FSM does not ldr #0x58 directly)")

# [D] remaining writer candidates
all_lines += window(0x10026CB20, 0x10026CBA0, "writer cand 0x10026cb54")
all_lines += window(0x10027FD90, 0x10027FE30, "writer cand 0x10027fde4")

# [E] cmp #0x55/#0x41 with crypto bl within 10 insns (non-island)
L.append("\n[E] length-compare -> crypto-bl proximity (non-island):")
cur = 0x1002B0000
seen = 0
while cur < 0x100355000 and seen < 40:
    o = m.vm_to_off(cur)
    if o is None:
        cur += 4
        continue
    chunk = data[o:o + 0x8000]
    insns = list(md.disasm(chunk, cur))
    for i, ins in enumerate(insns):
        if ins.mnemonic in ("cmp", "subs") and re.search(
                r"#0x(55|41|45|51)(?![0-9a-f])", ins.op_str):
            # look ahead 12 insns for a bl
            for j in range(i + 1, min(i + 13, len(insns))):
                if insns[j].mnemonic == "bl":
                    try:
                        t = int(insns[j].op_str.lstrip("#"), 16)
                    except ValueError:
                        continue
                    nm = ann_bl(t)
                    if any(k in nm.lower() for k in (
                            "key", "point", "import", "parse", "ec", "cc",
                            "sec", "ccec", "sha", "digest", "hmac")):
                        L.append(f"    {hex(ins.address)}: {ins.mnemonic} "
                                 f"{ins.op_str} -> {hex(insns[j].address)} bl "
                                 f"{hex(t)} {nm}   ({name_at(ins.address)})")
                        seen += 1
                    break
    cur += 0x8000

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate118-out.txt")
outp.write_text("\n".join(L + all_lines), encoding="utf-8", errors="replace")
print("\n".join(L))
print(f"\nSAVED {len(L) + len(all_lines)} lines -> {outp}")
