"""record6 C-field extended -- identify the real construction of serverKP[65:85].

Real C matched NOTHING simple (SHA1(X||Y), SHA1(03||X||Y), SHA256[:20]...).
The captured handshake plist has sibling fields (HRM, SUInfo, FDRBlob) --
C may be a hash/MAC over those, or over the SEC1 point, or a truncated
SHA256.  Offline only, no device traffic.

Evidence: lab/logs/record6_cfield2.txt
"""
from __future__ import annotations

import hashlib
import hmac
import itertools
import pathlib
import plistlib
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

LAB = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab")
OUT = LAB / "logs" / "record6_cfield2.txt"
lines: list[str] = []


def log(s=""):
    print(s, flush=True)
    lines.append(s)
    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8", errors="replace")


hs_path = LAB / "logs" / "hs-resp-20261214-210530.plist"
d = plistlib.loads(hs_path.read_bytes())
kp = d["serverKP"]
X, Y, C = kp[1:33], kp[33:65], kp[65:85]
log(f"serverKP C = {C.hex()}")
log(f"fields: {sorted(d)}")

# candidate inputs
blobs: dict[str, bytes] = {
    "X": X, "Y": Y, "XY": X + Y, "03XY": b"\x03" + X + Y,
    "04XY": b"\x04" + X + Y, "kp": kp, "kp65": kp[:65],
    "YX": Y + X,
}
for k, v in d.items():
    if k == "serverKP":
        continue
    if isinstance(v, bytes):
        blobs[k] = v
    elif isinstance(v, str):
        blobs[k] = v.encode()

# named singles
log("\n== single-field hashes ==")
for name, b in blobs.items():
    for alg, h in (("sha1", hashlib.sha1), ("sha256", hashlib.sha256)):
        dig = h(b).digest()
        if dig[:20] == C or dig[-20:] == C or dig == C:
            log(f"  *** {alg}({name}) matches (prefix={dig[:20]==C} suffix={dig[-20:]==C} full={dig==C})")

# pairs / triples over interesting inputs
log("\n== pair/triple hashes (XY-centric) ==")
core = ["XY", "03XY", "04XY", "X", "Y"]
extra = [k for k in blobs if k not in ("X", "Y", "XY", "03XY", "04XY", "kp", "kp65", "YX")]
found = False
for r in (2, 3):
    for combo in itertools.permutations(core + extra, r):
        if not any(c in combo for c in ("XY", "03XY", "04XY")):
            continue
        data = b"".join(blobs[c] for c in combo)
        dig = hashlib.sha1(data).digest()
        if dig == C:
            log(f"  *** SHA1({'|'.join(combo)}) == C")
            found = True
if not found:
    log("  no pair/triple match")

# HMAC with field keys
log("\n== hmac-sha1(key=msg) constructions ==")
for key_name, key in blobs.items():
    for msg_name, msg in blobs.items():
        if key_name == msg_name:
            continue
        if hmac.new(key, msg, hashlib.sha1).digest() == C:
            log(f"  *** HMAC-SHA1(key={key_name}, msg={msg_name}) == C")
            found = True

# hex-encoded variants of XY
log("\n== hex/uppercase encodings ==")
for name, b in (("XY", X + Y), ("04XY", b"\x04" + X + Y), ("kp", kp)):
    for enc in (b.hex().encode(), b.hex().upper().encode()):
        if hashlib.sha1(enc).digest() == C:
            log(f"  *** SHA1(hex({name})) == C")
            found = True

# maybe C is an ECDSA sig r||s? no, 20B.  Maybe it's SHA1 of pubkey DER?
log("\n== SEC1/pubkey-encodings ==")
from cryptography.hazmat.primitives.asymmetric import ec  # noqa: E402

try:
    pub = ec.EllipticCurvePublicNumbers(
        int.from_bytes(X, "big"), int.from_bytes(Y, "big"),
        ec.SECP256R1()).public_key()
    from cryptography.hazmat.primitives import serialization  # noqa: E402
    der = pub.public_bytes(serialization.Encoding.DER,
                           serialization.PublicFormat.SubjectPublicKeyInfo)
    spki = pub.public_bytes(serialization.Encoding.DER,
                            serialization.PublicFormat.UncompressedPoint)
    for nm, b in (("spki-der", der), ("sec1-der", spki),
                  ("x962-04", b"\x04" + X + Y)):
        for alg, h in (("sha1", hashlib.sha1), ("sha256", hashlib.sha256)):
            dig = h(b).digest()
            if dig[:20] == C or dig == C:
                log(f"  *** {alg}({nm}) matches")
                found = True
except Exception as e:  # noqa: BLE001
    log(f"  pubkey build fail: {e}")

if not found:
    log("\nNO MATCH -- C construction still unknown")
log("done")
