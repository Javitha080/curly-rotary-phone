"""Case-alias write test: does `com.apple.PurpleBuddy` reach the real prefs domain?

The lowercase domain (`com.apple.purplebuddy`) is the real purplebuddy prefs and
SetValue is prohibited there. The capitalised alias returns the same dict on read
and accepts SetValue. This test writes `SetupDone=True` through the alias and
checks whether the lowercase read changes. If it does, the alias is a write
bypass; it is reverted immediately and the result is recorded either way.

    python lab/tools/setup_setvalue_caseprobe.py
"""
from __future__ import annotations

import os

import asyncio
import json
import pathlib
import sys
import time
import warnings

warnings.filterwarnings("ignore")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
LOWER = "com.apple.purplebuddy"
UPPER = "com.apple.PurpleBuddy"
KEY = "SetupDone"


async def read_real(ld):
    return await ld.get_value(domain=LOWER, key=KEY)


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    C.ensure_dirs()
    report: dict = {"ts": C.now_iso(), "udid": UDID}

    ld = await create_using_usbmux(serial=UDID)
    try:
        report["real_before"] = repr(await read_real(ld))
        print(f"[+] real before: {report['real_before']}", flush=True)

        try:
            resp = await ld.set_value(True, domain=UPPER, key=KEY)
            report["alias_set"] = repr(resp)[:400]
            print(f"[+] alias SetValue(True) -> {repr(resp)[:200]}", flush=True)
        except Exception as e:  # noqa: BLE001
            report["alias_set"] = f"ERR {type(e).__name__}: {e}"[:300]
            print(f"[x] alias SetValue ERROR: {type(e).__name__}: {e}", flush=True)

        try:
            report["real_after"] = repr(await read_real(ld))
        except Exception as e:  # noqa: BLE001
            report["real_after"] = f"ERR {type(e).__name__}: {e}"
        print(f"[+] real after: {report['real_after']}", flush=True)

        try:
            report["alias_read_after"] = repr(await ld.get_value(domain=UPPER))[:600]
        except Exception as e:  # noqa: BLE001
            report["alias_read_after"] = f"ERR {type(e).__name__}: {e}"
        print(f"[+] alias read after: {report['alias_read_after'][:200]}", flush=True)

        # Revert if the alias write reached the real domain.
        if "True" in report["real_after"]:
            try:
                await ld.set_value(False, domain=UPPER, key=KEY)
                report["revert"] = repr(await read_real(ld))
                print(f"[!] reverted, real now: {report['revert']}", flush=True)
            except Exception as e:  # noqa: BLE001
                report["revert_error"] = f"{type(e).__name__}: {e}"[:300]
                print(f"[!] REVERT FAILED: {type(e).__name__}: {e}", flush=True)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    ts = time.strftime("%Y%m%d-%H%M%S")
    out = C.SNAPSHOTS / f"setup-case-alias-{ts}.json"
    out.write_text(json.dumps(report, indent=1, default=str), encoding="utf-8")
    print(f"[*] wrote {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
