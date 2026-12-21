"""b1_dbg1 -- debug rapportd objc classlist/method decode + find AdHoc selector VAs."""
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


def cstr(va, n=300):
    b = m.read(va, n) or b""
    return b.split(b"\0")[0].decode("utf-8", "replace")


def fixp(p):
    return (p & 0xFFFFFFFF) + BASE


cl = next(s for s in m.sections if s["name"] == "__objc_classlist")
L.append("classlist 0x%x size 0x%x" % (cl["addr"], cl["size"]))
raw = ds(cl["addr"], cl["addr"] + cl["size"])

# first 15 class entries
for i in range(0, min(len(raw), 15 * 8), 8):
    q = struct.unpack_from("<Q", raw, i)[0]
    va = fixp(q)
    try:
        roq = struct.unpack("<Q", ds(va + 0x20, va + 0x28))[0]
        ro = fixp(roq)
        nq = struct.unpack("<Q", ds(ro + 0x18, ro + 0x20))[0]
        nm = cstr(fixp(nq))
        mlq = struct.unpack("<Q", ds(ro + 0x20, ro + 0x28))[0]
        ml = fixp(mlq)
        flags, cnt = struct.unpack("<II", ds(ml, ml + 8))
        L.append("  [%d] cls=0x%x raw=0x%x ro=0x%x name=%r ml=0x%x flags=0x%x cnt=%d"
                 % (i // 8, va, q, ro, nm, ml, flags, cnt))
        # sample first 3 methods of first 3 classes
        if i < 24 and cnt and cnt < 4000:
            ent = ml + 8
            for j in range(min(cnt, 3)):
                if flags & 0x80000000:
                    e = ds(ent + j * 12, ent + j * 12 + 12)
                    no, to, io = struct.unpack("<iii", e)
                    L.append("      rel sel=%r imp=0x%x"
                             % (cstr(ent + j * 12 + no), ent + j * 12 + 8 + io))
                else:
                    e = ds(ent + j * 24, ent + j * 24 + 24)
                    sp, tp, ip = struct.unpack("<QQQ", e)
                    L.append("      abs sel=%r imp=0x%x"
                             % (cstr(fixp(sp)), fixp(ip)))
    except Exception as ex:  # noqa: BLE001
        L.append("  [%d] cls=0x%x raw=0x%x ERR %s" % (i // 8, va, q, ex))

# selector VAs in methname
mn = next(s for s in m.sections if s["name"] == "__objc_methname")
mnb = ds(mn["addr"], mn["addr"] + mn["size"])
L.append("")
L.append("methname selector VAs:")
for needle in (b"addOrUpdateAdHocPairedIdentity:\x00",
               b"addOrUpdateAdHocPairedIdentity:error:\x00",
               b"identitiesOfType:error:\x00",
               b"deviceIRKData\x00", b"edPKData\x00"):
    p = 0
    while True:
        k = mnb.find(needle, p)
        if k < 0:
            break
        L.append("  %r -> 0x%x" % (needle[:-1].decode(), mn["addr"] + k))
        p = k + 1

# scan ALL method lists for those name VAs (absolute qword or relative delta)
targets = {}
for needle in (b"addOrUpdateAdHocPairedIdentity:\x00",
               b"addOrUpdateAdHocPairedIdentity:error:\x00"):
    k = mnb.find(needle)
    if k >= 0:
        targets[mn["addr"] + k] = needle[:-1].decode()
L.append("")
L.append("scan __objc_const for name pointers: %s"
         % {hex(k): v for k, v in targets.items()})
const = next((s for s in m.sections if s["name"] == "__objc_const"), None)
if const:
    cb = ds(const["addr"], const["addr"] + const["size"])
    for i in range(0, len(cb) - 7, 8):
        q = struct.unpack_from("<Q", cb, i)[0]
        for tva in targets:
            # auth fixup stores target in low32; rebase in low40 -- match low32,
            # bind bit (62) must be clear (that would be an import, not a name)
            if (q & 0xFFFFFFFF) == (tva & 0xFFFFFFFF) and \
                    (q & 0x4000000000000000) == 0:
                L.append("  abs @0x%x q=0x%x -> name match; imp q @+16 = 0x%x"
                         % (const["addr"] + i, q,
                            struct.unpack_from("<Q", cb, i + 16)[0]))
    # relative: int32 delta where entry+0+no == target (name field at entry+0)
    for i in range(0, len(cb) - 12, 4):
        no = struct.unpack_from("<i", cb, i)[0]
        name_va = const["addr"] + i + no
        if name_va in targets:
            io = struct.unpack_from("<i", cb, i + 8)[0]
            imp = const["addr"] + i + 8 + io
            L.append("  rel @0x%x no=%d name=0x%x imp=0x%x"
                     % (const["addr"] + i, no, name_va, imp))

outp = LAB / "logs" / "b1-dbg1.txt"
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED -> %s" % outp)
