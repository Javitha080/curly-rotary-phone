"""AFC write matrix: fwrite content to several paths (fresh connection per
path) to determine whether the content-write block is path-specific."""
from __future__ import annotations

import os

import asyncio
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

C.setup_console()

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
CANARY = b"AFCMATRIX-27.2.1-" + b"Z" * 48
PATHS = [
    "/_mx_root.bin",
    "/Books/_mx_books.bin",
    "/DCIM/_mx_dcim.bin",
    "/Downloads/_mx_down.bin",
    "/iTunes_Control/_mx_itc.bin",
    "/iTunes_Control/iTunes/_mx_itunes.bin",
    "/Media/_mx_media.bin",
    "/PhotoData/_mx_pd.bin",
]


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.afc import AfcService

    results: list[str] = []
    for remote in PATHS:
        try:
            ld = await create_using_usbmux(serial=UDID, connection_type="USB")
            afc = AfcService(ld)
            fh = await afc.fopen(remote, "w")
            try:
                n = await afc.fwrite(fh, CANARY)
                await afc.fclose(fh)
                back = await afc.get_file_contents(remote)
                ok = back == CANARY
                results.append(f"[W-OK ] {remote}: wrote={n} readback={len(back)} match={ok}")
                try:
                    await afc.rm(remote)
                except Exception:  # noqa: BLE001
                    pass
            except Exception as exc:  # noqa: BLE001
                results.append(f"[W-FAIL] {remote}: {type(exc).__name__}: {exc}")
                try:
                    await afc.fclose(fh)
                except Exception:  # noqa: BLE001
                    pass
                # cleanup the 0-byte file if created
                try:
                    await afc.rm(remote)
                except Exception:  # noqa: BLE001
                    pass
            await ld.close()
        except Exception as exc:  # noqa: BLE001
            results.append(f"[CONN ] {remote}: {type(exc).__name__}: {exc}")

    out = C.LOGS / "afc-write-matrix.txt"
    out.write_text("\n".join(results) + "\n", encoding="utf-8")
    print("\n".join(results))
    print(f"[+] -> {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
