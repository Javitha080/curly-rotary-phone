"""Revert the two inert probe writes (both proven to have no effect on any
consumer, but restoring original state):

1. allow-hactivation -> False in default + com.apple.mobile.iTunes domains
   (was set True by hact_setvalue_test.py; inert - MAD reads device tree).
2. AMFI DeveloperModeStatus -> False (was set True by devmode_setvalue.py;
   inert - QueryDeveloperModeStatus unchanged).

Read-back after each write as receipt. Single connection, sequential.

Evidence: lab/logs/revert_pending.txt
"""
from __future__ import annotations

import asyncio
import datetime as dt
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
NOTES = ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))

import activation as act  # noqa: E402

LOG = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\revert_pending.txt")
lines: list[str] = []


def log(s: str) -> None:
    print(s, flush=True)
    lines.append(f"{dt.datetime.now().strftime('%H:%M:%S')} {s}")
    LOG.write_text("\n".join(lines) + "\n", encoding="utf-8")


async def main() -> None:
    log("=== revert pending inert writes ===")
    ld = await act.connect()
    try:
        # 1. allow-hactivation in default domain
        for domain in (None, "com.apple.mobile.iTunes"):
            try:
                before = await ld.get_value(domain=domain, key="allow-hactivation")
                log(f"allow-hactivation[{domain}] before: {before!r}")
                resp = await ld.set_value(False, domain, "allow-hactivation")
                log(f"  set_value(False) -> {resp!r}")
                after = await ld.get_value(domain=domain, key="allow-hactivation")
                log(f"  after: {after!r}")
            except Exception as e:
                log(f"allow-hactivation[{domain}] FAILED: {type(e).__name__}: {e}")

        # 2. AMFI DeveloperModeStatus
        amfi = "com.apple.security.mac.amfi"
        try:
            before = await ld.get_value(domain=amfi, key="DeveloperModeStatus")
            log(f"DeveloperModeStatus before: {before!r}")
            resp = await ld.set_value(False, amfi, "DeveloperModeStatus")
            log(f"  set_value(False) -> {resp!r}")
            after = await ld.get_value(domain=amfi, key="DeveloperModeStatus")
            log(f"  after: {after!r}")
        except Exception as e:
            log(f"DeveloperModeStatus FAILED: {type(e).__name__}: {e}")
    finally:
        try:
            await ld.close()
        except Exception:
            pass
    log("done")


if __name__ == "__main__":
    asyncio.run(main())
