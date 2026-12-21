"""record6 C-field #3 -- which curve (if any) does the REAL serverKP point lie on?

cryptography rejected SECP256R1 for the captured real KP.  Try the usual
256-bit suspects on every real serverKP we have (capture + snapshot origs).
Also sanity-check OUR constructed KP validates on SECP256R1 (proves the
checker works).

Evidence: lab/logs/record6_cfield3.txt
"""
from __future__ import annotations

import json
import pathlib
import plistlib
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

from cryptography.hazmat.primitives.asymmetric import ec  # noqa: E402

LAB = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab")
OUT = LAB / "logs" / "record6_cfield3.txt"
lines: list[str] = []


def log(s=""):
    print(s, flush=True)
    lines.append(s)
    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8", errors="replace")


CURVES = {
    "secp256r1": ec.SECP256R1,
    "secp256k1": getattr(ec, "SECP256K1", None),
    "brainpoolP256r1": getattr(ec, "BrainpoolP256R1", None),
}
CURVES = {k: v for k, v in CURVES.items() if v is not None}


def check(tag: str, kp: bytes) -> None:
    if not kp or len(kp) != 85:
        log(f"  {tag}: bad len {len(kp) if kp else None}")
        return
    x = int.from_bytes(kp[1:33], "big")
    y = int.from_bytes(kp[33:65], "big")
    on = []
    for name, cls in CURVES.items():
        try:
            ec.EllipticCurvePublicNumbers(x, y, cls()).public_key()
            on.append(name)
        except Exception:  # noqa: BLE001
            pass
    # also plain on-curve equation check for P-256 (p, a, b)
    p = 0xFFFFFFFF00000001000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFF
    a, b = p - 3, 0x5AC635D8AA3A93E7B3EBBD55769886BC651D06B0CC53B0F63BCE3C3E27D2604B
    lhs = (y * y) % p
    rhs = (x * x * x + a * x + b) % p
    log(f"  {tag}: x,y on-curve(secp256r1 eq)={lhs == rhs}  curves={on or 'NONE'}")


# captured real
hs = LAB / "logs" / "hs-resp-20261214-210530.plist"
if hs.exists():
    d = plistlib.loads(hs.read_bytes())
    check("captured real", d.get("serverKP"))

# snapshot real + ours
for snap in sorted((LAB / "snapshots").glob("record-craft*.json")):
    rep = json.loads(snap.read_text(encoding="utf-8"))
    if "our_serverKP_hex" in rep:
        check(f"{snap.name} OUR", bytes.fromhex(rep["our_serverKP_hex"]))
    for i, c in enumerate(rep.get("cases", []), 1):
        if c.get("orig_kp_hex"):
            check(f"{snap.name} case{i} real", bytes.fromhex(c["orig_kp_hex"]))

log("done")
