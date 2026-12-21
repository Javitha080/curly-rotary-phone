"""Dump the Value returned by CreateActivationInfoRequest with
Options[FactoryActivation]=1 on 24B156. Local evidence only; may contain
device identifiers, so it is written under lab/pulled and never published.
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

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402

SERVICE = "com.apple.mobileactivationd"
UDID = os.environ.get("DEVICE_UDID")


def describe(obj, depth=0):
    if isinstance(obj, dict):
        return {str(k): describe(v, depth + 1) for k, v in obj.items()} if depth < 4 else f"<dict {len(obj)}>"
    if isinstance(obj, list):
        return [describe(v, depth + 1) for v in obj[:8]] if depth < 4 else f"<list {len(obj)}>"
    if isinstance(obj, bytes):
        return {"__bytes__": len(obj), "head": obj[:16].hex()}
    if isinstance(obj, str):
        return obj if len(obj) <= 120 else obj[:120] + "..."
    return obj


async def amain() -> int:
    ld = await create_using_usbmux(serial=UDID)
    try:
        async with await ld.start_lockdown_service(SERVICE) as svc:
            result = await svc.send_recv_plist({
                "Command": "CreateActivationInfoRequest",
                "Options": {"FactoryActivation": 1},
            })
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    C.ensure_dirs()
    outdir = C.ROOT / "lab" / "pulled"
    outdir.mkdir(parents=True, exist_ok=True)
    stamp = C.stamp()
    raw = outdir / f"factory-activation-info-{stamp}.plist"
    raw.write_bytes(plistlib.dumps(result, fmt=plistlib.FMT_BINARY))
    summary = describe(result)
    (outdir / f"factory-activation-info-{stamp}.json").write_text(
        json.dumps(summary, indent=2, default=str), encoding="utf-8")
    print(json.dumps(summary, indent=2, default=str)[:6000])
    print("[*] raw:", raw)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
