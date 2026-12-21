"""Exercise the legacy lockdown `Activate` request with a self-signed record.

The daemon's lockdown server (com.apple.mobileactivationd) has no `Activate`
command; the legacy request is handled by lockdownd, which links
MobileActivation.framework in-process and uses a different validation entry
than the host `HandleActivationInfoRequest` path.

The record is built the same way as ma_nofactory_probe: a self-signed RSA
AccountTokenCertificate, an AccountToken XML/binary blob, and a PKCS#1 v1.5
SHA-1 signature over the token. Three transports are tried because lockdownd's
parser is not documented:

  1. binary plist bytes          -> ActivationRecord: <data>
  2. XML plist bytes             -> ActivationRecord: <data>
  3. the record as a dict        -> ActivationRecord: <dict>

Read-only apart from the Activate request itself. State is re-read after each
attempt and any change is reported.

Evidence: lab/snapshots/lockdown-activate-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import plistlib
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

from cryptography.hazmat.primitives import hashes  # noqa: E402
from cryptography.hazmat.primitives.asymmetric import padding  # noqa: E402

STATE_KEYS = ("ActivationState", "BrickState", "ActivationStateAcknowledged")


async def state(ld) -> dict:
    out = {}
    for key in STATE_KEYS:
        try:
            val = await asyncio.wait_for(ld.get_value(key=key), timeout=6)
            out[key] = str(val)
        except Exception as exc:  # noqa: BLE001
            out[key] = f"<{type(exc).__name__}: {exc}>"
    return out


def build_record(serial: str, udid: str) -> tuple[dict, bytes]:
    import ssl

    key, der = act.rsa_key_and_cert()
    pem = ssl.DER_cert_to_PEM_cert(der).encode()
    token = {"SerialNumber": serial, "UniqueDeviceID": udid}
    xml = plistlib.dumps(token, fmt=plistlib.FMT_XML)
    binary = plistlib.dumps(token, fmt=plistlib.FMT_BINARY)
    sig = key.sign(binary, padding.PKCS1v15(), hashes.SHA1())
    record = {
        "AccountToken": binary,
        "AccountTokenXML": xml,
        "AccountTokenSignature": sig,
        "SerialNumber": serial,
        "UniqueDeviceID": udid,
        "LDActivationVersion": 2,
        "AccountTokenCertificate": pem,
    }
    return record, xml


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    stamp = time.strftime("%Y%m%d-%H%M%S")
    snap: dict = {"ts": stamp, "steps": []}
    ld = await create_using_usbmux()
    try:
        snap["identity"] = {
            "ProductType": await ld.get_value(key="ProductType"),
            "ProductVersion": await ld.get_value(key="ProductVersion"),
            "BuildVersion": await ld.get_value(key="BuildVersion"),
            "UniqueDeviceID": ld.udid,
            "SerialNumber": await ld.get_value(key="SerialNumber"),
        }
        snap["before"] = await state(ld)
        print("before:", snap["before"])

        record, xml = build_record(snap["identity"]["SerialNumber"], ld.udid)
        attempts = [
            ("binary-data", {"ActivationRecord": plistlib.dumps(record, fmt=plistlib.FMT_BINARY)}),
            ("xml-data", {"ActivationRecord": plistlib.dumps(record, fmt=plistlib.FMT_XML)}),
            ("dict", {"ActivationRecord": record}),
        ]
        for label, options in attempts:
            entry = {"label": label, "sent_type": type(options["ActivationRecord"]).__name__}
            try:
                resp = await asyncio.wait_for(
                    ld._request("Activate", options), timeout=25
                )
                entry["resp"] = str(resp)[:1800]
            except Exception as exc:  # noqa: BLE001
                entry["exc"] = f"{type(exc).__name__}: {exc}"
            after = await state(ld)
            entry["after"] = after
            snap["steps"].append(entry)
            print(f"{label}: {entry.get('resp') or entry.get('exc')}")
            print(f"  after: {after}")
            await asyncio.sleep(1.0)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    snap["after"] = snap["steps"][-1]["after"] if snap["steps"] else None
    out = C.SNAPSHOTS / f"lockdown-activate-{stamp}.json"
    out.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
