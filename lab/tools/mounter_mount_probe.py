"""Drive mobile_image_mounter upload+mount and watch for path construction.

Sequence per case:
  1. ReceiveBytes 64-byte marker under a given ImageType (ack -> complete)
  2. MountImage with the same ImageType and a dummy signature
  3. Re-list the AFC Media tree for any new entry

Cases include a traversal-shaped ImageType ("../Downloads/mnt-trav") to test
whether the daemon concatenates ImageType into a staging path inside Media.
A dummy signature means mount must fail; nothing can actually mount.

Run under lab/tools/syslog_capture.py to catch the daemon's own log lines.

Evidence: lab/snapshots/mounter-mount-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import sys
import time

sys.path.insert(0, "lab/tools")
import _common as C  # noqa: E402

SERVICE = "com.apple.mobile.mobile_image_mounter"
MARKER = b"MA-MOUNT-PROBE-" + b"B" * 48
CASES = ["Developer", "../Downloads/mnt-trav", "Personalized"]


async def mounter_round(ld, image_type: str) -> dict:
    from pymobiledevice3.services.mobile_image_mounter import MobileImageMounterService

    out: dict = {"image_type": image_type}
    try:
        async with MobileImageMounterService(ld) as mounter:
            await mounter.upload_image(image_type, MARKER, b"\x00" * 128)
            out["upload"] = "complete"
            try:
                resp = await asyncio.wait_for(
                    mounter.mount_image(image_type, b"\x00" * 128), timeout=20
                )
                out["mount"] = str(resp)[:800]
            except Exception as exc:  # noqa: BLE001
                out["mount_exc"] = f"{type(exc).__name__}: {exc}"[:800]
    except Exception as exc:  # noqa: BLE001
        out["exc"] = f"{type(exc).__name__}: {exc}"[:800]
    return out


async def media_listing(ld) -> dict:
    from pymobiledevice3.services.afc import AfcService

    out: dict = {}
    async with AfcService(ld) as afc:
        for path in ("/", "/Downloads", "/DCIM", "/iTunes_Control"):
            try:
                out[path] = sorted(await afc.listdir(path))[:120]
            except Exception as exc:  # noqa: BLE001
                out[path] = f"<{type(exc).__name__}: {exc}>"
    return out


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    stamp = time.strftime("%Y%m%d-%H%M%S")
    snap: dict = {"ts": stamp, "cases": []}
    ld = await create_using_usbmux()
    try:
        snap["before"] = await media_listing(ld)
        for image_type in CASES:
            row = await mounter_round(ld, image_type)
            row["media"] = await media_listing(ld)
            snap["cases"].append(row)
            print(json.dumps(row, indent=2, default=str))
            await asyncio.sleep(1.0)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    out = C.SNAPSHOTS / f"mounter-mount-{stamp}.json"
    out.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print("[*] evidence:", out)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
