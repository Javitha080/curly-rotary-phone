"""No-op SetValue permission test on the purplebuddy setup domain.

Writes the CURRENT value back (`SetupDone=False`) and reads it again. Nothing on
the device changes if the write is accepted; the test only measures whether
lockdownd allows the host to write this domain.

    python lab/tools/setup_setvalue_noop.py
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
DOMAIN = "com.apple.PurpleBuddy"
KEY = "SetupDone"


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    C.ensure_dirs()
    report: dict = {"ts": C.now_iso(), "udid": UDID, "domain": DOMAIN, "key": KEY}

    ld = await create_using_usbmux(serial=UDID)
    try:
        before = await ld.get_value(domain=DOMAIN, key=KEY)
        report["before"] = before
        print(f"[+] before: {before!r}", flush=True)

        try:
            resp = await ld.set_value(before, domain=DOMAIN, key=KEY)
            report["set_response"] = repr(resp)[:400]
            print(f"[+] SetValue(current) response: {resp!r}", flush=True)
        except Exception as e:  # noqa: BLE001
            report["set_error"] = f"{type(e).__name__}: {e}"[:300]
            print(f"[x] SetValue(current) ERROR: {type(e).__name__}: {e}", flush=True)

        try:
            after = await ld.get_value(domain=DOMAIN, key=KEY)
        except Exception as e:  # noqa: BLE001
            after = f"ERR {type(e).__name__}: {e}"
        report["after"] = repr(after)[:200]
        print(f"[+] after: {after!r}", flush=True)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    ts = time.strftime("%Y%m%d-%H%M%S")
    out = C.SNAPSHOTS / f"setup-setvalue-noop-{ts}.json"
    out.write_text(json.dumps(report, indent=1, default=str), encoding="utf-8")
    print(f"[*] wrote {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
