"""gate91c -- enumerate site-C dispatch slots for idx 0..0x440 (state space,
both flag variants) and dump ALL decoded targets + which fall inside the
site-C function itself (0x1001a7e88..) vs elsewhere."""
from __future__ import annotations

import pathlib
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
L: list[str] = []

TABLE = 0x1003E3FB0
seen: dict[int, list[int]] = {}
for idx in range(0, 0x440):
    slot = TABLE + idx * 8
    r = fixups.slot(slot)
    tgt = None
    if isinstance(r, tuple) and len(r) >= 2 and isinstance(r[1], int):
        tgt = r[1]
    elif isinstance(r, int):
        tgt = r
    if tgt:
        seen.setdefault(tgt, []).append(idx)

L.append(f"[1] unique targets idx 0..0x43f: {len(seen)}")
for t in sorted(seen):
    where = ("siteC-fn" if 0x1001A7E88 <= t < 0x1001A8800 else
             "verifyFSM" if 0x1001EF8B8 <= t < 0x1001F0600 else
             "0x1001axxx" if 0x1001A0000 <= t < 0x1001B0000 else
             "0x1001exxx" if 0x1001E0000 <= t < 0x1001F0000 else
             "0x1002xxxx" if 0x100200000 <= t < 0x100300000 else
             "0x10034xxx" if 0x100340000 <= t < 0x100350000 else "other")
    L.append(f"      {hex(t)} [{where}] idx={[hex(i) for i in seen[t][:6]]}"
             f"{'...' if len(seen[t]) > 6 else ''} n={len(seen[t])}")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate91c-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L))
for ln in L:
    print(ln[:300])
