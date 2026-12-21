"""gate109 -- dump mobileactivationd symtab; query names for the verify chain
and session/handshake/key functions.

Evidence: lab/disasm/syms-mad-24B156.txt  (full dump, sorted by VA)
Prints: target VA names + filtered name list.
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)
data = BIN.read_bytes()

ncmds = struct.unpack_from("<I", data, 16)[0]
off = 32
symtab = None
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from("<II", data, off)
    if cmd == 0x2:
        symtab = struct.unpack_from("<IIII", data, off + 8)
    off += cmdsz
symoff, nsyms, stroff, _ = symtab
syms = []
for i in range(nsyms):
    so, sc, ti, si, d = struct.unpack_from("<IBBHQ", data, symoff + i * 16)
    if d:
        name = data[stroff + so:stroff + so + 200].split(b"\0")[0].decode(
            "latin1")
        syms.append((d, name))
syms.sort()

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm"
    r"\syms-mad-24B156.txt")
outp.write_text("\n".join(f"{hex(d)}  {n}" for d, n in syms),
                encoding="utf-8", errors="replace")
print(f"DUMPED {len(syms)} symbols -> {outp.name}")

TARGETS = [0x10034A1D0, 0x100348168, 0x10034841C, 0x100342314,
           0x1003469C4, 0x100346D5C, 0x100348644, 0x1003413B8,
           0x100328D08, 0x100329CC4, 0x100340D54, 0x100342038,
           0x100341E34, 0x100344E6C, 0x1000045D0, 0x100200E74,
           0x1001EF8B8, 0x1001A7E88, 0x100329F34, 0x10032F218,
           0x1002FCE30, 0x1002D9D30, 0x1002DA638, 0x10034710C,
           0x100324014, 0x100325068, 0x1002E8E7C, 0x10031FDF8,
           0x100320EEC, 0x1002E081C, 0x100341874, 0x100341AA4,
           0x100344DDC]
print("\n== target VA names ==")
symap = {}
for d, n in syms:
    symap.setdefault(d, []).append(n)
for t in TARGETS:
    # nearest symbol <= t (in case of inner labels)
    if t in symap:
        print(f"  {hex(t)} = {symap[t][0]}")
        continue
    best = None
    for d, n in syms:
        if d <= t:
            best = (d, n)
        else:
            break
    if best:
        print(f"  {hex(t)} ~ {hex(best[0])} {best[1]} (+{hex(t - best[0])})")
    else:
        print(f"  {hex(t)} = ?")

KEYS = ("session", "Session", "handshake", "Handshake", "verify", "Verify",
        "signature", "Signature", "serverKP", "key", "Key", "record",
        "Record", "ars", "ARS", "encrypt", "decrypt", "sign", "Sign")
print("\n== filtered names (session/handshake/verify/key/sign/record) ==")
seen = set()
for d, n in syms:
    if n in seen:
        continue
    if any(k in n for k in KEYS) and not n.startswith("___"):
        seen.add(n)
        print(f"  {hex(d)}  {n}")
