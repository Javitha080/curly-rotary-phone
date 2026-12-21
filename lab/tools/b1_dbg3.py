"""b1_dbg3 -- dump raw qwords at method-name target cells + candidate decodes."""
from __future__ import annotations

import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M  # noqa: E402

LAB = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab")
BIN = (LAB / "pulled" / "24B156-remote" / "24B156__iPhone13,2_3"
       / "usr" / "libexec" / "rapportd")
BASE = 0x100000000

m = M.MachO(str(BIN))
L: list[str] = []


def cstr(va, n=200):
    b = m.read(va, n) or b""
    return b.split(b"\0")[0]


def sec_of(va):
    s = m.section_of(va)
    if isinstance(s, dict):
        return s.get("name", "?")
    return str(s) if s else "?"


L.append("sections near 0x10027d000 / 0x10021b000:")
for s in m.sections:
    if 0x1001c0000 <= s["addr"] <= 0x100290000:
        L.append("  %-20s 0x%x..0x%x" % (s["name"], s["addr"],
                                         s["addr"] + s["size"]))

for loc in (0x10027D9C0, 0x10027EEF0, 0x10027F660, 0x10027F488, 0x10027D828):
    raw = m.read(loc, 8)
    q = struct.unpack("<Q", raw)[0]
    L.append("")
    L.append("cell 0x%x sec=%s raw=%s q=0x%x" % (loc, sec_of(loc),
                                                raw.hex(), q))
    cands = []
    cands.append(("low32+BASE", (q & 0xFFFFFFFF) + BASE))
    c43 = q & 0x7FFFFFFFFFF
    if BASE <= c43 < BASE + 0x10000000:
        cands.append(("43bit", c43))
    if BASE <= q < BASE + 0x10000000:
        cands.append(("abs", q))
    if q & 0x8000000000000000:
        cands.append(("auth-low32", (q & 0xFFFFFFFF) + BASE))
    for lbl, t in dict.fromkeys(cands):
        s = cstr(t)
        ok = s and all(32 <= c < 127 for c in s)
        L.append("    %-10s -> 0x%x %r %s" % (lbl, t, s[:50],
                                              "PRINT" if ok else ""))
    s = cstr(loc)
    L.append("    direct     -> %r" % s[:50])

outp = LAB / "logs" / "b1-dbg3.txt"
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED -> %s" % outp)
