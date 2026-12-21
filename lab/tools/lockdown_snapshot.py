"""Snapshot the device's lockdown identity and activation-relevant fields.

Saves the full dictionary to lab/snapshots/lockdown-*.json and prints a short,
optionally redacted table.

    python lab/tools/lockdown_snapshot.py
    python lab/tools/lockdown_snapshot.py --redact
"""
from __future__ import annotations

import argparse
import asyncio
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

FIELDS = [
    "ProductType",
    "ProductVersion",
    "BuildVersion",
    "ActivationState",
    "BrickState",
    "ProductionSOC",
    "FusingStatus",
    "BasebandVersion",
    "BasebandStatus",
    "BasebandActivationTicketVersion",
    "BasebandChipID",
    "BasebandCertId",
    "SIMStatus",
    "SIMTrayStatus",
    "RegionCode",
    "PasswordProtected",
    "UniqueDeviceID",
    "SerialNumber",
    "InternationalMobileEquipmentIdentity",
    "InternationalMobileEquipmentIdentity2",
    "WiFiAddress",
    "BluetoothAddress",
]


def mask(value, keep: int = 4) -> str:
    text = str(value)
    if len(text) <= keep * 2:
        return text[:keep] + "*" * max(0, len(text) - keep)
    return f"{text[:keep]}...{text[-keep:]}"


def normalize(value):
    if isinstance(value, bytes):
        return value.hex()
    return value


async def run(args) -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    C.ensure_dirs()
    ld = await create_using_usbmux()
    try:
        info = await ld.get_value()
    finally:
        try:
            await ld.close()
        except Exception:
            pass

    clean = {k: normalize(v) for k, v in info.items()}
    out = C.SNAPSHOTS / f"lockdown-{C.stamp()}.json"
    out.write_text(json.dumps(clean, indent=2, default=str, ensure_ascii=False), encoding="utf-8")

    print(f"[*] {C.now_iso()}")
    for key in FIELDS:
        if key not in clean:
            continue
        value = clean[key]
        if args.redact and key in {
            "UniqueDeviceID",
            "SerialNumber",
            "InternationalMobileEquipmentIdentity",
            "InternationalMobileEquipmentIdentity2",
            "WiFiAddress",
            "BluetoothAddress",
        }:
            value = mask(value, 4 if "Address" in key else 6)
        print(f"    {key:<38} {value!r}")

    bb = clean.get("BasebandKeyHashInformation")
    if isinstance(bb, dict):
        skey = bb.get("SKeyHash")
        if isinstance(skey, dict):
            skey = skey.get("$hex", skey)
        print(f"    {'BasebandKeyHashInformation.SKeyStatus':<38} {bb.get('SKeyStatus')!r}")
        print(f"    {'BasebandKeyHashInformation.SKeyHash':<38} {str(skey)[:16]}...")

    print(f"[*] full snapshot: {out}")
    return 0


def main() -> int:
    C.setup_console()
    ap = argparse.ArgumentParser(description="Lockdown snapshot")
    ap.add_argument("--redact", action="store_true", help="mask identifiers on the console")
    args = ap.parse_args()
    return asyncio.run(run(args))


if __name__ == "__main__":
    raise SystemExit(main())
