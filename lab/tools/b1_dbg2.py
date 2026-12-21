"""b1_dbg2 -- solve relative method-list name offset encoding (rapportd)."""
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


def ds(va0, va1):
    oo = m.vm_to_off(va0)
    if oo is None:
        return b""
    return m.data[oo:oo + (va1 - va0)]


def cstr(va, n=200):
    b = m.read(va, n) or b""
    return b.split(b"\0")[0]


# RPNFCTransaction method list (from dbg1): ml=0x1001c84f0 flags=0x8000000c cnt=29
ml = 0x1001C84F0
hdr = ds(ml, ml + 8)
L.append("hdr: %s" % hdr.hex())
flags, cnt = struct.unpack("<II", hdr)
L.append("flags=0x%x cnt=%d" % (flags, cnt))

ent = ml + 8
blob = ds(ent, ent + 12 * 6)
L.append("first 72 bytes of entries: %s" % blob.hex())

# methname range for plausibility
mn = next(s for s in m.sections if s["name"] == "__objc_methname")
lo, hi = mn["addr"], mn["addr"] + mn["size"]
L.append("methname 0x%x..0x%x" % (lo, hi))


def try_variant(label, fn, maxj=6):
    ok = 0
    for j in range(maxj):
        base = ent + j * 12
        no = struct.unpack_from("<i", ds(base, base + 4))[0]
        va = fn(base, no)
        s = cstr(va)
        printable = s and all(32 <= c < 127 for c in s[:40])
        if printable:
            ok += 1
        L.append("  j=%d %s -> va=0x%x %r%s"
                 % (j, label, va, s[:40].decode("utf-8", "replace"),
                    " OK" if printable else ""))
    L.append("  %s: %d/%d printable" % (label, ok, maxj))


# variants for name offset base
try_variant("ent+no", lambda base, no: base + no)
try_variant("ent+4+no", lambda base, no: base + 4 + no)
try_variant("ent+8+no", lambda base, no: base + 8 + no)
try_variant("ml+8+no", lambda base, no: ml + 8 + no)
try_variant("ml+no", lambda base, no: ml + no)

# also: maybe entries are 16 bytes? try stride 16 at ent+no
L.append("")
L.append("stride-16 check:")
for j in range(4):
    base = ent + j * 16
    no = struct.unpack_from("<i", ds(base, base + 4))[0]
    va = base + no
    s = cstr(va)
    L.append("  j=%d base=0x%x no=%d va=0x%x %r" % (
        j, base, no, va, s[:40]))

# and: maybe header is 4 bytes (count only in flags high?) -- try ent=ml+4
L.append("")
L.append("header-4 check (ent=ml+4):")
ent2 = ml + 4
for j in range(4):
    base = ent2 + j * 12
    no = struct.unpack_from("<i", ds(base, base + 4))[0]
    va = base + no
    s = cstr(va)
    L.append("  j=%d base=0x%x no=%d va=0x%x %r" % (j, base, no, va, s[:40]))

outp = LAB / "logs" / "b1-dbg2.txt"
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED -> %s" % outp)
