"""Submit the device's own factory ActivationInfo as an activation record.

New input vs earlier self-signed matrices: AccountTokenSignature is the
device's FairPlaySignature (RSA-1024/SHA-1) over the exact ActivationInfoXML,
with the device's Apple-issued FairPlay leaf certificate.

Cases vary only the certificate encoding / field placement. One submission per
fresh connection; state re-read after each. No writes other than what
mobileactivationd itself does with a record.
"""
from __future__ import annotations

import asyncio
import json
import os
import pathlib
import plistlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from cryptography import x509
from cryptography.hazmat.primitives import serialization
from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402

SERVICE = "com.apple.mobileactivationd"
UDID = os.environ.get("DEVICE_UDID")
ROOT = C.ROOT
PULLED = ROOT / "lab" / "pulled"


def split_certs(chain: bytes):
    certs = []
    pos = 0
    while pos < len(chain) - 4:
        if chain[pos] == 0x30 and chain[pos + 1] == 0x82:
            ln = int.from_bytes(chain[pos + 2:pos + 4], "big") + 4
            try:
                certs.append(x509.load_der_x509_certificate(chain[pos:pos + ln]))
                pos += ln
                continue
            except Exception:
                pass
        pos += 1
    return certs


def pem(cert) -> bytes:
    return cert.public_bytes(serialization.Encoding.PEM)


async def send(payload: dict) -> dict:
    ld = await create_using_usbmux(serial=UDID)
    try:
        async with await ld.start_lockdown_service(SERVICE) as svc:
            return await asyncio.wait_for(svc.send_recv_plist(payload), timeout=20)
    except Exception as exc:  # noqa: BLE001
        return {"Error": f"<{type(exc).__name__}: {exc}>"}
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass


async def state() -> dict:
    ld = await create_using_usbmux(serial=UDID)
    try:
        out = {}
        for key in ("ActivationState", "BrickState"):
            try:
                out[key] = await ld.get_value(key=key)
            except Exception as exc:  # noqa: BLE001
                out[key] = f"<{type(exc).__name__}>"
        return out
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass


async def amain() -> int:
    src = sorted(PULLED.glob("factory-activation-info-*.plist"))[-1]
    outer = plistlib.loads(src.read_bytes())["Value"]
    xml = outer["ActivationInfoXML"]
    chain_der = outer["FairPlayCertChain"]
    sig = outer["FairPlaySignature"]
    certs = split_certs(chain_der)
    leaf = certs[0]
    inner = plistlib.loads(xml)
    print(f"[*] source {src.name}: xml={len(xml)} chain={len(certs)} certs sig={len(sig)}")

    base = {
        "AccountToken": xml,
        "AccountTokenXML": xml,
        "AccountTokenSignature": sig,
        "FairPlayCertChain": chain_der,
        "FairPlaySignature": sig,
        "ActivationInfoXML": xml,
        "SerialNumber": inner["SerialNumber"],
        "UniqueDeviceID": inner["UniqueDeviceID"],
        "LDActivationVersion": 2,
        "ActivationRandomness": inner["ActivationRandomness"],
    }
    for k in ("InternationalMobileEquipmentIdentity",
              "InternationalMobileEquipmentIdentity2",
              "MobileEquipmentIdentifier",
              "ProductType", "BuildVersion", "UniqueChipID"):
        if k in inner:
            base[k] = inner[k]

    chain_pem = b"".join(pem(c) for c in certs)
    cases = [
        ("leaf PEM + chain PEM", {"AccountTokenCertificate": pem(leaf),
                                  "DeviceCertificate": chain_pem}),
        ("leaf DER + chain DER", {"AccountTokenCertificate": leaf.public_bytes(serialization.Encoding.DER),
                                  "DeviceCertificate": chain_der}),
        ("chain only PEM", {"DeviceCertificate": chain_pem}),
        ("leaf PEM only", {"AccountTokenCertificate": pem(leaf)}),
    ]

    snap = {"started": C.now_iso(), "source": src.name, "initial": await state(), "cases": []}
    print("[*] initial", snap["initial"])
    for label, extra in cases:
        record = dict(base)
        record.update(extra)
        result = await send({"Command": "HandleActivationInfoRequest", "Value": record})
        err = str(result.get("Error")) if isinstance(result, dict) else str(result)
        row = {"label": label, "keys": sorted(result) if isinstance(result, dict) else None,
               "error": err[:1600]}
        snap["cases"].append(row)
        print(f"  {label:<24} keys={row['keys']} err={err[:110]!r}")
        snap.setdefault("states", []).append(await state())
    print("[*] final", await state())
    path = C.SNAPSHOTS / f"ma-fairplay-record-{C.stamp()}.json"
    path.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print("[*] evidence:", path)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
