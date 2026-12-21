"""Test whether mobile_image_mounter.ReceiveBytes stages attacker bytes and where.

Sends a tiny, non-executable payload as ImageType "Developer" with a dummy
signature, drains the ack/complete handshake, then inventories the AFC-visible
Media tree for new files. Nothing is mounted.

If the upload completes, the staged path is the candidate for an ImageType
path-injection test on the next run.

Evidence: lab/snapshots/mounter-upload-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import sys
import time

sys.path.insert(0, "lab/tools")
import _common as C  # noqa: E402

SERVICE = "com.apple.mobile.mobile_image_mounter"
PAYLOAD = b"MA-PLACEMENT-PROBE-" + b"A" * 45  # 64 bytes, not a disk image


async def list_media(ld) -> dict:
    from pymobiledevice3.services.afc import AfcService

    out: dict = {}
    try:
        async with await ld.start_lockdown_service("com.apple.afc") as svc:
            afc = AfcService(ld, service=svc)
            for path in ("/", "/Downloads", "/ImageMounter", "/iTunes_Control",
                         "/iTunes_Control/iTunes", "/PhotoData", "/Books"):
                try:
                    names = await afc.listdir(path)
                    out[path] = sorted(names)[:60]
                except Exception as exc:  # noqa: BLE001
                    out[path] = f"<{type(exc).__name__}: {exc}>"
    except Exception as exc:  # noqa: BLE001
        out["_open"] = f"<{type(exc).__name__}: {exc}>"
    return out


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    stamp = time.strftime("%Y%m%d-%H%M%S")
    snap: dict = {"ts": stamp, "payload_len": len(PAYLOAD)}
    ld = await create_using_usbmux()
    try:
        snap["before_media"] = await list_media(ld)

        result: dict = {}
        try:
            async with await ld.start_lockdown_service(SERVICE) as svc:
                req = {
                    "Command": "ReceiveBytes",
                    "ImageType": "Developer",
                    "ImageSize": len(PAYLOAD),
                    "ImageSignature": b"\x00" * 128,
                }
                ack = await asyncio.wait_for(svc.send_recv_plist(req), timeout=15)
                result["ack"] = str(ack)
                if ack.get("Status") == "ReceiveBytesAck":
                    await svc.sendall(PAYLOAD)
                    done = await asyncio.wait_for(svc.recv_plist(), timeout=30)
                    result["done"] = str(done)
                else:
                    result["done"] = "<no ack>"
        except Exception as exc:  # noqa: BLE001
            result["exc"] = f"{type(exc).__name__}: {exc}"
        snap["receive"] = result
        print("receive:", result)

        await asyncio.sleep(1.0)
        snap["after_media"] = await list_media(ld)
        for path, names in snap["after_media"].items():
            print(f"{path}: {names}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    out = C.SNAPSHOTS / f"mounter-upload-{stamp}.json"
    out.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print("[*] evidence:", out)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
