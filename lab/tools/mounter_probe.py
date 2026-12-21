"""Measure the mobile_image_mounter surface on the Unactivated device.

Read-only queries first: CopyDevices, DeveloperMode status, nonce, personalization
identifiers and LookupImage for each known image type. No uploads here.

The service is implemented by /usr/libexec/mobile_storage_proxy and is offered
before activation. If ReceiveBytes is reachable, the next probe tests where the
bytes land.

Evidence: lab/snapshots/mounter-surface-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import sys
import time

sys.path.insert(0, "lab/tools")
import _common as C  # noqa: E402

SERVICE = "com.apple.mobile.mobile_image_mounter"

QUERIES = [
    {"Command": "CopyDevices"},
    {"Command": "QueryDeveloperModeStatus"},
    {"Command": "QueryNonce"},
    {"Command": "QueryPersonalizationIdentifiers"},
    {"Command": "LookupImage", "ImageType": "Developer"},
    {"Command": "LookupImage", "ImageType": "Personalized"},
    {"Command": "LookupImage", "ImageType": "Cryptex1"},
]


async def one(ld, request: dict) -> dict:
    try:
        async with await ld.start_lockdown_service(SERVICE) as svc:
            resp = await asyncio.wait_for(svc.send_recv_plist(request), timeout=12)
        return {"resp": str(resp)[:1200]}
    except Exception as exc:  # noqa: BLE001
        return {"exc": f"{type(exc).__name__}: {exc}"}


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    stamp = time.strftime("%Y%m%d-%H%M%S")
    rows = []
    ld = await create_using_usbmux()
    try:
        for req in QUERIES:
            row = {"request": req, **await one(ld, req)}
            rows.append(row)
            print(f"{req.get('Command'):<32} {req.get('ImageType', ''):<14} {row.get('resp', row.get('exc'))}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    out = C.SNAPSHOTS / f"mounter-surface-{stamp}.json"
    out.write_text(json.dumps(rows, indent=2, default=str), encoding="utf-8")
    print("[*] evidence:", out)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
