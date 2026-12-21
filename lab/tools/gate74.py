"""gate74 -- resolve _mbdz5ztWyQD dispatch targets.

gate41 scanned 0x1003e3fb0..0x1003e4700 (index 0..0xEA) but the trampoline
indexes [base + w9*8] with w9 = (sbox result & 0xff) + 0x70b, so the real
slots are at 0x1003e3fb0 + 0x70b*8 = 0x1003e7808 .. 0x1003e8008.

This gate:
  (a) segment provenance of base / indexed slots / direct slots
  (b) raw qword dump of the indexed zone + mask candidates
  (c) fixups.slot() resolution (chained fixups) for direct + indexed slots
  (d) S-box constancy model: c(b) = (b ^ t2[t1[b]^0x11]) & 0xff
      -> exact slot index if constant
Evidence: lab/logs/gate74-out.txt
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


def qword(va: int) -> int | None:
    try:
        return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]
    except Exception:  # noqa: BLE001
        return None


def bytes_at(va: int, n: int) -> bytes:
    try:
        o = m.vm_to_off(va)
        return data[o:o + n]
    except Exception:  # noqa: BLE001
        return b""


def seg_of(va: int) -> str:
    for s in m.segments:
        if s["vmaddr"] <= va < s["vmaddr"] + s["filesize"]:
            return f'{s["segname"] if "segname" in s else s.get("name","?")}+{hex(va - s["vmaddr"])}'
    return "?"


BASE = 0x1003E3FB0
IDX_LO = BASE + 0x70B * 8          # 0x1003e7808
IDX_HI = BASE + 0x80B * 8          # exclusive-ish top of range

L.append(f"[a] base {hex(BASE)} -> {seg_of(BASE)}")
L.append(f"[a] indexed zone {hex(IDX_LO)}..{hex(IDX_HI)} -> {seg_of(IDX_LO)}")
for va in (0x1003E4360, 0x1003E42C8):
    L.append(f"[a] direct slot {hex(va)} -> {seg_of(va)}")

# (d) S-box constancy
t1 = bytes_at(0x1003A3880, 256)
t2 = bytes_at(0x1003A3980, 256)
L.append(f"[d] t1={len(t1)}B t2={len(t2)}B (seg {seg_of(0x1003A3880)})")
if len(t1) == 256 and len(t2) == 256:
    cs = {(b ^ t2[t1[b] ^ 0x11]) & 0xFF for b in range(256)}
    L.append(f"[d] constancy set = {sorted(cs)} (n={len(cs)})")
    for c in sorted(cs):
        L.append(f"[d]   candidate index = 0x70b+{hex(c)} -> slot {hex(BASE + (0x70b + c) * 8)}")

# (b) raw dump of indexed zone
L.append("[b] indexed zone qwords:")
rows = []
for va in range(IDX_LO - 0x10, IDX_HI + 0x10, 8):
    q = qword(va)
    if q:
        rows.append((va, q))
L.append(f"[b] {len(rows)} non-zero qwords")
for va, q in rows:
    cands = []
    for mask, name in (
        (0xFFFFFFFFFFFF, "d48"),
        (0x7FFFFFFFFFF, "d43"),
        (0xFFFFFFFFF, "d36"),
        (0x1FFFFFFFFFF, "d41"),
    ):
        t = q & mask
        if 0x100000000 <= t < 0x100500000:
            cands.append(f"{name}:{hex(t)}")
    L.append(f"    {hex(va)}: {hex(q)} -> {cands}")

# (c) fixups resolution
L.append("[c] fixups.slot:")
for va in [0x1003E4360, 0x1003E42C8] + [v for v, _ in rows[:40]]:
    try:
        r = fixups.slot(va)
        L.append(f"    {hex(va)}: {r!r}")
    except Exception as e:  # noqa: BLE001
        L.append(f"    {hex(va)}: ERR {e}")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate74-out.txt"
)
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:400])
