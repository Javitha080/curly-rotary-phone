"""One-line live device state probe."""
import asyncio
import sys
import pathlib

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    ld = await create_using_usbmux()
    v = ld.all_values
    print({
        "udid": ld.udid,
        "product": v.get("ProductType"),
        "version": v.get("ProductVersion"),
        "build": v.get("BuildVersion"),
        "state": v.get("ActivationState"),
        "brick": v.get("BrickState"),
        "baseband_ticket": v.get("BasebandActivationTicketVersion"),
    })
    await ld.close()
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
