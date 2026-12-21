"""Read the setup-state preference domains a lockdownd host can see.

Read-only: only GetValue is sent. The goal is to find whether lockdownd exposes
the purplebuddy setup flags (`SetupDone`, `SetupState`, ...) over lockdown, which
would make a non-destructive setup dismiss test possible.

    python lab/tools/setup_state_probe.py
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

DOMAINS = {
    "com.apple.purplebuddy": [
        "SetupDone", "SetupState", "SetupFinishedAllSteps",
        "FirstPurpleBuddyCompletion", "iTunesSetupComplete",
    ],
    "com.apple.PurpleBuddy": ["SetupDone", "SetupState"],
    "com.apple.mobile.lockdown": ["SetupDone", "SetupState", "BrickState", "ActivationState"],
    "com.apple.mobileactivationd": ["ActivationState", "BrickState"],
}


def _short(v, n=240):
    s = repr(v)
    return s if len(s) <= n else s[:n] + f"...<{len(s)}>"


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    C.ensure_dirs()
    report: dict = {"ts": C.now_iso(), "udid": UDID, "reads": []}

    ld = await create_using_usbmux(serial=UDID)
    try:
        print(f"[+] paired={ld.paired}", flush=True)
        for domain, keys in DOMAINS.items():
            for key in keys:
                row = {"domain": domain, "key": key}
                try:
                    val = await ld.get_value(domain=domain, key=key)
                    row["value"] = _short(val)
                except Exception as e:  # noqa: BLE001
                    row["error"] = f"{type(e).__name__}: {e}"[:240]
                report["reads"].append(row)
                print(f"  {domain:<30} {key:<28} -> {row.get('value', row.get('error'))}", flush=True)

        # whole-domain reads (key omitted)
        for domain in ("com.apple.purplebuddy", "com.apple.PurpleBuddy"):
            row = {"domain": domain, "key": None}
            try:
                val = await ld.get_value(domain=domain)
                row["value"] = _short(val, 800)
            except Exception as e:  # noqa: BLE001
                row["error"] = f"{type(e).__name__}: {e}"[:240]
            report["reads"].append(row)
            print(f"  {domain:<30} {'<whole domain>':<28} -> {row.get('value', row.get('error'))}", flush=True)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    ts = time.strftime("%Y%m%d-%H%M%S")
    out = C.SNAPSHOTS / f"setup-state-{ts}.json"
    out.write_text(json.dumps(report, indent=1, default=str), encoding="utf-8")
    print(f"[*] wrote {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
