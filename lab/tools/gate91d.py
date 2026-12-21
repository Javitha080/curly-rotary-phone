"""gate91d -- site-C dispatch targets filtered by PAC diversity 0x94f.

site-C: ldr x0,[table, w17, sxtw #3]; braa x0, x17=0x94f
-> only slots with stored diversity (qword bits 32-47) == 0x94f authenticate.
Enumerate idx 0..0x1000, filter div==0x94f, list targets. Then for each
target: is it inside site-C fn, verify FSM, or elsewhere? Also do the same
for modifier 0x8c0c (site-C's other known diversifier per gate79).
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import fixups  # noqa: E402
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)
m = M.MachO(str(BIN))
data = m.data
L: list[str] = []

TABLE = 0x1003E3FB0
for MOD in (0x94F, 0x8C0C, 0xF8AF, 0xCD9B, 0xD16):
    hits = []
    for idx in range(0, 0x1000):
        sv = TABLE + idx * 8
        o = m.vm_to_off(sv)
        if o is None:
            continue
        q = struct.unpack_from("<Q", data, o)[0]
        if q == 0:
            continue
        div = (q >> 32) & 0xFFFF
        if div != MOD:
            continue
        r = fixups.slot(sv)
        tgt = None
        if isinstance(r, tuple) and len(r) >= 2 and isinstance(r[1], int):
            tgt = r[1]
        elif isinstance(r, int):
            tgt = r
        if tgt:
            hits.append((idx, tgt))
    L.append(f"[1] diversity {hex(MOD)}: {len(hits)} slots")
    for idx, t in hits:
        where = ("siteC-fn" if 0x1001A7E88 <= t < 0x1001A9000 else
                 "verifyFSM" if 0x1001EF8B8 <= t < 0x1001F0600 else
                 "mbdz/xtiKg-region" if 0x100340000 <= t < 0x100350000 else
                 "0x1001xxxx" if 0x100100000 <= t < 0x100200000 else
                 "0x1002xxxx" if 0x100200000 <= t < 0x100300000 else "other")
        L.append(f"      idx={hex(idx)} -> {hex(t)} [{where}]")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate91d-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L))
for ln in L:
    print(ln[:300])
