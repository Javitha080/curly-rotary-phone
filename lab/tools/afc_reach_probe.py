"""Read-only AFC reachability probe after a Trust pairing.

Lists the AFC root and attempts a few parent/absolute paths. Nothing is written.
"""
import asyncio
import os
import sys

from pymobiledevice3.lockdown import create_using_usbmux
from pymobiledevice3.services.afc import AfcService

UDID = os.environ.get("DEVICE_UDID")


async def main() -> int:
    ld = await create_using_usbmux(serial=UDID, autopair=False)
    print("Paired:", ld.paired)
    print("ActivationState:", ld.get_value("ActivationState"))
    try:
        svc = AfcService(ld)
        await svc.connect()
    except Exception as exc:  # noqa: BLE001
        print("afc connect failed:", type(exc).__name__, exc)
        await ld.close()
        return 1
    for path in ["/", "..", "/var", "/var/mobile", "/var/mobile/Library",
                 "/var/mobile/Library/Preferences", "/private/var/mobile/Media"]:
        try:
            names = await svc.listdir(path)
            print(f"{path!r}: {len(names)} entries: {names[:8]}")
        except Exception as exc:  # noqa: BLE001
            print(f"{path!r}: {type(exc).__name__}: {exc}"[:220])
    await svc.close()
    await ld.close()
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
