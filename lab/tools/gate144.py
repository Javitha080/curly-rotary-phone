"""gate144 -- dump raw auth-stub instructions + fix slot decode.

gate143 [A] resolve_stub returned '? (no slot)' for all -- dump the raw
insns at each stub VA to learn the real pattern. Also re-decode table
slots with correct 0x100000000 OR, and window the keygen continuation
candidates (slots 0x718..0x738 targets).

Evidence: lab/logs/gate144-out.txt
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
        return "%s+%s" % (best[0], hex(va - best[1])) if va != best[1] else best[0]
    return "?"


def disasm_list(va0: int, va1: int) -> list:
    out = []
    cur = va0
    while cur < va1:
        oo = m.vm_to_off(cur)
        if oo is None:
            cur += 4
            continue
        take = min(0x8000, va1 - cur, len(data) - oo)
        got = list(md.disasm(data[oo:oo + take], cur))
        if not got:
            cur += 4
            continue
        out.extend(got)
        cur = got[-1].address + got[-1].size
    return out


# --- [A] raw dump of each stub ---------------------------------------------
L.append("[A] raw auth-stub dumps:")
for va in (0x10034EB6C, 0x10034EF0C, 0x10034EC6C, 0x10034E87C,
           0x10034F04C, 0x10034F12C, 0x10034F00C, 0x10034F11C,
           0x10034F05C, 0x10034E80C):
    L.append("  --- stub %s ---" % hex(va))
    for ins in disasm_list(va, va + 0x20):
        L.append("    %s: %s %s" % (hex(ins.address), ins.mnemonic, ins.op_str))
        if ins.mnemonic in ("braa", "br", "b", "ret"):
            break

# --- [B] table slot decode fix ---------------------------------------------
L.append("")
L.append("[B] table slots 0x718..0x738 with correct OR:")
tbl = m.vm_to_off(0x1003E3FB0)
for i in range(0x718, 0x739):
    off = tbl + 8 * i
    q = struct.unpack_from("<Q", data, off)[0]
    low = q & 0xFFFFFFFF
    tgt = 0x100000000 | low
    L.append("   idx %s -> %s | %s" % (hex(i), hex(tgt), name_at(tgt)))

# --- [C] resolve via got_binds for the decoded targets ----------------------
L.append("")
L.append("[C] got_binds entries near the stub slots (first 40):")
# print some got binds to understand format
cnt = 0
for slot, nm in sorted(fixups_got.items()):
    if cnt >= 40:
        break
    L.append("   slot %s = %s" % (hex(slot), nm))
    cnt += 1

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate144-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
