"""record6 post-mortem gate -- validate the KP_C field guess.

Decision table assumed echo==OURS => our serverKP was PARSED (not just
stored verbatim).  If the real 85-byte serverKP's C field (bytes 65..85)
is NOT SHA1(X||Y), our forged KP is malformed -> the daemon may have
rejected/misparsed it and fallen back to session-generated key material,
which would misattribute an untested H1 as H2.

Checks, per real serverKP available:
  C == SHA1(X||Y)?  SHA256(X||Y)[:20]?  SHA1(03||X||Y)?  SHA1(kp[:65])?
  SHA1(X)? SHA1(Y)?  first bytes of SHA1(X||Y||...) variants

Sources:
  lab/logs/hs-resp-20261214-210530.plist   (captured real handshake)
  lab/snapshots/record-craft6-*.json        (orig_kp_hex per case = real
                                             fresh KPs from albert)
  lab/snapshots/record-craft5-*.json        (orig/fed KPs)

Evidence: lab/logs/record6_cfield.txt
"""
from __future__ import annotations

import hashlib
import json
import pathlib
import plistlib
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

LAB = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab")
OUT = LAB / "logs" / "record6_cfield.txt"
lines: list[str] = []


def log(s=""):
    print(s, flush=True)
    lines.append(s)
    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8", errors="replace")


def check(tag: str, kp: bytes) -> None:
    if kp is None:
        log(f"  {tag}: <none>")
        return
    log(f"  {tag}: len={len(kp)} head={kp[:6].hex()}...")
    if len(kp) != 85:
        log("    (not 85B -- skipping split)")
        return
    pfx, X, Y, C = kp[0], kp[1:33], kp[33:65], kp[65:85]
    log(f"    prefix={pfx:#x} C={C.hex()}")
    cands = {
        "SHA1(X||Y)": hashlib.sha1(X + Y).digest(),
        "SHA256(X||Y)[:20]": hashlib.sha256(X + Y).digest()[:20],
        "SHA1(03||X||Y)": hashlib.sha1(bytes([pfx]) + X + Y).digest(),
        "SHA1(kp[:65])": hashlib.sha1(kp[:65]).digest(),
        "SHA1(X)": hashlib.sha1(X).digest(),
        "SHA1(Y)": hashlib.sha1(Y).digest(),
        "SHA1(Y||X)": hashlib.sha1(Y + X).digest(),
        "SHA1(kp[:64])": hashlib.sha1(kp[:64]).digest(),
        "SHA1(X||Y||03)": hashlib.sha1(X + Y + bytes([pfx])).digest(),
        "SHA256(X||Y)[:20] le": hashlib.sha256(X + Y).digest()[:20][::-1],
    }
    hit = False
    for name, v in cands.items():
        if v == C:
            log(f"    *** MATCH: C == {name}")
            hit = True
    if not hit:
        log("    no match among common constructions")
        # show SHA1(X||Y) for eyeballing
        log(f"    SHA1(X||Y) = {hashlib.sha1(X + Y).digest().hex()}")


# 1) captured real handshake
hs = LAB / "logs" / "hs-resp-20261214-210530.plist"
log("== hs-resp-20261214-210530 ==")
if hs.exists():
    d = plistlib.loads(hs.read_bytes())
    kp = d.get("serverKP")
    check("captured serverKP", kp if isinstance(kp, bytes) else None)
    if not isinstance(kp, bytes):
        log(f"    serverKP type={type(kp)} keys={sorted(d)}")
else:
    log("  MISSING")

# 2) snapshots: real (orig) KPs
for snap in sorted((LAB / "snapshots").glob("record-craft*.json")):
    log(f"\n== {snap.name} ==")
    try:
        rep = json.loads(snap.read_text(encoding="utf-8"))
    except Exception as e:  # noqa: BLE001
        log(f"  parse fail: {e}")
        continue
    if "our_serverKP_hex" in rep:
        okp = bytes.fromhex(rep["our_serverKP_hex"])
        check("OUR_SERVER_KP (as constructed)", okp)
    for i, c in enumerate(rep.get("cases", []), 1):
        orig = c.get("orig_kp_hex")
        fed = c.get("fed_kp_hex")
        if orig:
            check(f"case{i} orig(real)", bytes.fromhex(orig))
        if fed and fed != orig:
            check(f"case{i} fed", bytes.fromhex(fed))

log("\ndone")
