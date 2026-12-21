"""Diagnose the AFC write termination on the unactivated iPhone 12.

Sequence: identity -> baseline listdir -> write attempt -> is the connection
still alive? -> retry in a subdirectory -> pull crash reports (if afcd died,
its report is the evidence).
"""
from __future__ import annotations

import asyncio
import json
import time
import warnings
from pathlib import Path

warnings.filterwarnings("ignore")

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.afc import AfcService  # noqa: E402

SNAP = Path("lab/snapshots")


async def ident(d) -> dict:
    o = {}
    for k in ("ProductType", "ProductVersion", "BuildVersion", "UniqueDeviceID",
              "SerialNumber", "ActivationState", "BrickState"):
        try:
            o[k] = await d.get_value(key=k)
        except Exception as e:  # noqa: BLE001
            o[k] = f"<{type(e).__name__}>"
    return o


async def main() -> int:
    ts = time.strftime("%Y%m%d-%H%M%S")
    res: dict = {"ts": ts}
    d = await create_using_usbmux()
    res["identity"] = await ident(d)
    print("identity:", json.dumps(res["identity"]))

    afc = AfcService(d)
    res["steps"] = []

    def note(k, v):
        res["steps"].append({k: v})
        print(f"  {k}: {v}")

    # baseline
    try:
        note("baseline_listdir", await afc.listdir("/"))
    except Exception as e:  # noqa: BLE001
        note("baseline_err", f"{type(e).__name__}: {e}")

    # --- attempt 1: new file at AFC root --------------------------------
    p1 = "/.ma_afc_diag1.txt"
    try:
        await afc.set_file_contents(p1, b"diag1\n")
        note("write1", "accepted")
        note("write1_exists", await afc.exists(p1))
    except Exception as e:  # noqa: BLE001
        note("write1_err", f"{type(e).__name__}: {e}")

    # --- is the connection still alive? ----------------------------------
    try:
        note("post_listdir", await afc.listdir("/"))
        note("connection_alive", True)
    except Exception as e:  # noqa: BLE001
        note("connection_alive", f"False ({type(e).__name__}: {e})")

    # --- attempt 2: new AFC connection, subdirectory ---------------------
    try:
        afc2 = AfcService(d)
        note("listdir2", await afc2.listdir("/Downloads"))
        p2 = "/Downloads/.ma_afc_diag2.txt"
        try:
            await afc2.set_file_contents(p2, b"diag2\n")
            note("write2", "accepted")
            note("write2_exists", await afc2.exists(p2))
        except Exception as e:  # noqa: BLE001
            note("write2_err", f"{type(e).__name__}: {e}")
    except Exception as e:  # noqa: BLE001
        note("attempt2_err", f"{type(e).__name__}: {e}")

    # --- attempt 3: rename/mkdir instead of write ------------------------
    try:
        afc3 = AfcService(d)
        try:
            await afc3.makedirs("/.ma_afc_diagdir")
            note("mkdir", "accepted")
        except Exception as e:  # noqa: BLE001
            note("mkdir_err", f"{type(e).__name__}: {e}")
        try:
            await afc3.rm_single("/.ma_afc_diagdir")
            note("rmdir", "accepted")
        except Exception as e:  # noqa: BLE001
            note("rmdir_err", f"{type(e).__name__}: {e}")
    except Exception as e:  # noqa: BLE001
        note("attempt3_err", f"{type(e).__name__}: {e}")

    # --- crash reports ----------------------------------------------------
    try:
        from pymobiledevice3.services.crash_reports import CrashReportsService
        sig = str(CrashReportsService.__init__)
        note("crash_service_init_sig", sig[:200])
    except Exception as e:  # noqa: BLE001
        note("crash_service_import_err", f"{type(e).__name__}: {e}")

    res["identity_after"] = await ident(d)
    print("identity_after:", json.dumps(res["identity_after"]))

    p = SNAP / f"afc-diag-{ts}.json"
    p.write_text(json.dumps(res, indent=2, default=str), encoding="utf-8")
    print(f"wrote {p}")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
