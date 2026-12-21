"""No-op SetValue permission test on the lowercase purplebuddy domain.

The capitalised domain returned the whole dict and ignored the key. The real
preferences domain purplebuddy reads is the lowercase one, so the write channel
is measured there. The value written is the current value (False); the readback
tells whether lockdownd persists the write at all.

    python lab/tools/setup_setvalue_noop2.py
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
DOMAIN = "com.apple.purplebuddy"
KEY = "SetupDone"


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    C.ensure_dirs()
    report: dict = {"ts": C.now_iso(), "udid": UDID, "domain": DOMAIN, "key": KEY}

    ld = await create_using_usbmux(serial=UDID)
    try:
        before = await ld.get_value(domain=DOMAIN, key=KEY)
        report["before"] = repr(before)
        print(f"[+] before: {before!r}", flush=True)

        try:
            resp = await ld.set_value(False, domain=DOMAIN, key=KEY)
            report["set_response"] = repr(resp)[:400]
            print(f"[+] SetValue(False) response: {resp!r}", flush=True)
        except Exception as e:  # noqa: BLE001
            report["set_error"] = f"{type(e).__name__}: {e}"[:300]
            print(f"[x] SetValue(False) ERROR: {type(e).__name__}: {e}", flush=True)

        try:
            after = await ld.get_value(domain=DOMAIN, key=KEY)
        except Exception as e:  # noqa: BLE001
            after = f"ERR {type(e).__name__}: {e}"
        report["after"] = repr(after)
        print(f"[+] after: {after!r}", flush=True)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    ts = time.strftime("%Y%m%d-%H%M%S")
    out = C.SNAPSHOTS / f"setup-setvalue-noop2-{ts}.json"
    out.write_text(json.dumps(report, indent=1, default=str), encoding="utf-8")
    print(f"[*] wrote {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
