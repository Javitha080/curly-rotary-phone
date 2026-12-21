"""Identify every payload in the 24B156 IPSW extraction.

1) BuildManifest -> map each dmg/kernelcache filename to its role
   (OS / RestoreRamDisk / UpdateRamDisk / KernelCache / DeviceTree ...).
2) AEA header parse: profile id + TLV key/value pairs (looking for
   com.apple.wkms.url and any key-derivation hints).
3) IM4P ramdisks: locate the payload OCTET STRING and report its leading
   magic (bvx2 / LZSS / complzss / raw UDIF / encrypted).
4) The mystery 16 MB 141-08824-252.dmg: trailer + magic scan.
"""
from __future__ import annotations
import pathlib, struct, sys, plistlib, json

ROOT = pathlib.Path(r"C:\3uTools\iPhone13,2,iPhone13,3_27.2.1_24B156_Restore")

# ---------- 1) BuildManifest ----------
bm = ROOT / "BuildManifest.plist"
data = bm.read_bytes()
try:
    man = plistlib.loads(data)
except Exception as e:
    print(f"BuildManifest parse failed: {e}")
    man = None

if man:
    print("=== BuildManifest top-level keys ===")
    print(sorted(man.keys()))
    ids = man.get("BuildIdentities", [])
    print(f"\nBuildIdentities: {len(ids)}")
    for i, bi in enumerate(ids):
        info = bi.get("Info", {})
        print(f"\n-- identity {i}: BoardConfig={info.get('BoardConfig')} "
              f"DeviceClass={info.get('DeviceClass')} RestoreBehavior={info.get('RestoreBehavior')} "
              f"Variant={info.get('Variant')}")
        mf = bi.get("Manifest", {})
        for k in sorted(mf.keys()):
            v = mf[k]
            if isinstance(v, dict) and "Info" in v:
                inf = v["Info"] or {}
                print(f"     {k:24s} -> {inf.get('Path')!r} "
                      f"({inf.get('IsFirmwarePayload')}, {inf.get('IsLoaded')})")
            elif isinstance(v, dict):
                print(f"     {k:24s} -> {sorted(v.keys())}")

# ---------- 2) AEA headers ----------
print("\n=== AEA headers ===")
for p in sorted(ROOT.glob("*.dmg.aea")):
    with open(p, "rb") as fh:
        b = fh.read(4096)   # never read whole multi-GB AEA files
    if b[:4] != b"AEA1":
        print(f"  {p.name}: not AEA1"); continue
    profile = struct.unpack_from("<I", b, 4)[0]
    print(f"\n  {p.name}  size={p.stat().st_size}  profile={profile}")
    # dump printable TLV strings in the header region
    hdr_end = min(len(b), 4096)
    i = 0
    found = []
    while i < hdr_end - 4:
        # look for length-prefixed strings
        n = b[i]
        if 4 <= n <= 120 and i + 1 + n <= hdr_end:
            s = b[i+1:i+1+n]
            if all(32 <= c < 127 for c in s) and (b"." in s or b"/" in s or b"-" in s):
                found.append(s.decode())
                i += 1 + n
                continue
        i += 1
    for s in dict.fromkeys(found):
        print(f"     {s}")

# ---------- 3) IM4P ramdisks ----------
print("\n=== IM4P ramdisk payload magic ===")
MAGICS = {
    b"bvx2": "LZFSE", b"bvx-": "LZFSE raw", b"bvxn": "LZFSE none",
    b"LZSS": "LZSS", b"complzss": "complzss", b"bzlib": "bzlib",
    b"koly": "UDIF trailer", b"IM4P": "IM4P", b"IMG4": "IMG4",
    b"AEA1": "AEA1", b"\x7fELF": "ELF",
}
for p in sorted(ROOT.glob("*.dmg")):
    sz = p.stat().st_size
    with open(p, "rb") as fh:
        b = fh.read(min(sz, 8 * 1024 * 1024))   # head only (<=8MB)
        if sz > 8 * 1024 * 1024:
            fh.seek(-512, 2)
            tail = fh.read(512)
        else:
            tail = b[-512:] if len(b) >= 512 else b
    print(f"\n  {p.name}  size={sz}")
    # header region
    print(f"    head: {b[:32].hex(' ')}")
    # find first plausible payload magic anywhere in first 4 MB
    region = b[:4*1024*1024]
    hits = []
    for mag, name in MAGICS.items():
        j = region.find(mag)
        if j != -1:
            hits.append((j, name, mag.decode('latin1')))
    for j, name, _ in sorted(hits)[:12]:
        print(f"      magic {name:12s} @ +{j:#x}  ctx={b[j:j+24].hex(' ')}")
    # UDIF trailer: last 512 bytes
    print(f"    tail[-16:]: {tail[-16:].hex(' ')}")
    if tail[:4] == b"koly":
        print("    -> has UDIF 'koly' trailer (plain DMG)")

# ---------- 4) mystery 16 MB ----------
print("\n=== 141-08824-252.dmg deep scan ===")
p = ROOT / "141-08824-252.dmg"
b = p.read_bytes()
print(f"  size={len(b)} head={b[:64].hex(' ')}")
print(f"  tail={b[-64:].hex(' ')}")
for mag in (b"koly", b"bvx2", b"LZSS", b"IM4P", b"IMG4", b"AEA1", b"UDIF",
            b"\x7fELF", b"PK\x03\x04", b"bplist00", b"<?xml"):
    j = b.find(mag)
    if j != -1:
        print(f"  found {mag!r} @ {j:#x}")
# entropy-ish: count distinct bytes
print(f"  distinct bytes in first 64KB: {len(set(b[:65536]))}")
print(f"  distinct bytes overall (sampled 1MB): {len(set(b[::4096]))}")
