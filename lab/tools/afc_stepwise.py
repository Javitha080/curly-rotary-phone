"""AFC stepwise write probe: fresh connection per operation to isolate what
kills the link on 27.2.1. Tests: (1) plain read of an existing file,
(2) fopen write-mode only, (3) fopen+fclose, (4) fopen+fwrite of content."""
from __future__ import annotations

import os

import asyncio
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

C.setup_console()

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
CANARY = b"AFCSTEPWISE-27.2.1-" + b"Y" * 48


async def fresh():
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.afc import AfcService

    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    return ld, AfcService(ld)


async def main() -> int:
    from pymobiledevice3.exceptions import ConnectionTerminatedError  # noqa: F401

    results: list[str] = []

    # 1. plain read on a fresh connection
    try:
        ld, afc = await fresh()
        data = await afc.get_file_contents("/.ma_afc_probe_24b156.txt")
        results.append(f"[1 read      ] OK {len(data)} bytes head={data[:50]!r}")
        await ld.close()
    except Exception as exc:  # noqa: BLE001
        results.append(f"[1 read      ] FAIL {type(exc).__name__}: {exc}")

    # 2. fopen write-mode only
    try:
        ld, afc = await fresh()
        fh = await afc.fopen("/_step_fopen.bin", "w")
        results.append(f"[2 fopen w   ] OK fh={fh}")
        await afc.fclose(fh)
        results.append("[2 fclose    ] OK")
        await ld.close()
    except Exception as exc:  # noqa: BLE001
        results.append(f"[2 fopen w   ] FAIL {type(exc).__name__}: {exc}")

    # 3. does the empty file exist now?
    try:
        ld, afc = await fresh()
        st = await afc.stat("/_step_fopen.bin")
        results.append(f"[3 stat      ] OK size={st.get('st_size')} {st}")
        await afc.remove("/_step_fopen.bin")
        results.append("[3 rm        ] OK")
        await ld.close()
    except Exception as exc:  # noqa: BLE001
        results.append(f"[3 stat/rm   ] FAIL {type(exc).__name__}: {exc}")

    # 4. fopen + fwrite content
    try:
        ld, afc = await fresh()
        fh = await afc.fopen("/_step_write.bin", "w")
        results.append(f"[4 fopen w   ] OK fh={fh}")
        n = await afc.fwrite(fh, CANARY)
        results.append(f"[4 fwrite    ] OK wrote={n}")
        await afc.fclose(fh)
        results.append("[4 fclose    ] OK")
        await ld.close()
    except Exception as exc:  # noqa: BLE001
        results.append(f"[4 fwrite    ] FAIL {type(exc).__name__}: {exc}")

    # 5. read back on fresh connection
    try:
        ld, afc = await fresh()
        st = await afc.stat("/_step_write.bin")
        results.append(f"[5 stat      ] size={st.get('st_size')}")
        data = await afc.get_file_contents("/_step_write.bin")
        results.append(f"[5 read      ] {len(data)} bytes match={data == CANARY}")
        await afc.remove("/_step_write.bin")
        results.append("[5 rm        ] OK")
        await ld.close()
    except Exception as exc:  # noqa: BLE001
        results.append(f"[5 readback  ] FAIL {type(exc).__name__}: {exc}")

    # 6. Books dir: fopen + fwrite
    try:
        ld, afc = await fresh()
        fh = await afc.fopen("/_step_books.bin", "w")
        n = await afc.fwrite(fh, CANARY)
        await afc.fclose(fh)
        back = await afc.get_file_contents("/_step_books.bin")
        results.append(f"[6 books     ] wrote={n} readback={len(back)} match={back == CANARY}")
        await afc.remove("/_step_books.bin")
        await ld.close()
    except Exception as exc:  # noqa: BLE001
        results.append(f"[6 books     ] FAIL {type(exc).__name__}: {exc}")

    out = C.LOGS / "afc-stepwise.txt"
    out.write_text("\n".join(results) + "\n", encoding="utf-8")
    print("\n".join(results))
    print(f"[+] -> {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
