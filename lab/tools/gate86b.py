"""gate86b -- same scan but through fixups.slot() (the validated decoder)
plus a format census of raw qwords, in case my fmt mask is wrong."""
from __future__ import annotations

import pathlib
import struct
import sys
from collections import Counter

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
WANT = {0x100342314: "ccec-helper", 0x100342038: "rsa-helper",
        0x100342604: "ccec-helper2", 0x10034279c: "x962-helper"}

fmts = Counter()
hits = []
targets = {}
for i in range(0x1000):
    sv = TABLE + i * 8
    o = m.vm_to_off(sv)
    if o is None:
        continue
    q = struct.unpack_from("<Q", data, o)[0]
    if q == 0:
        continue
    fmts[(q >> 48) & 0xFFFF] += 1
    r = fixups.slot(sv)
    if isinstance(r, tuple) and len(r) >= 2 and isinstance(r[1], int):
        targets[r[1]] = r
        if r[1] in WANT:
            hits.append((i, sv, r))
    elif isinstance(r, int):
        targets[r] = r
        if r in WANT:
            hits.append((i, sv, ("?", r)))

L.append(f"[1] raw fmt census: { {hex(k): v for k, v in fmts.most_common(12)} }")
L.append(f"[2] unique decoded targets: {len(targets)}")
L.append(f"[3] hits on wanted helpers: {len(hits)}")
for i, sv, r in hits:
    L.append(f"      idx={hex(i)} slot={hex(sv)} -> {r}")

# also: does the table region even include these VAs as ANY slot?
near = [t for t in targets if abs(t - 0x100342314) < 0x4000]
L.append(f"[4] decoded targets near ccec-helper (±0x4000): "
         f"{[hex(t) for t in sorted(near)[:40]]}")

# where ARE 0x10034xxxx targets in the table at all?
seg = [t for t in targets if 0x100340000 <= t <= 0x100350000]
L.append(f"[5] table targets in 0x100340000..0x100350000: {len(seg)}")
for t in sorted(seg)[:60]:
    L.append(f"      {hex(t)}")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate86b-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L))
for ln in L:
    print(ln[:300])
