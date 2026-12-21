"""Capture mobileactivationd / Setup log traffic for 15 s."""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

PATTERNS = ("mobileactivationd", "MobileActivation", "activation", "Activation",
            "albert", "Albert", "Setup", "setup", "lockdownd", "WebSheet",
            "buddyml", "buddy")


async def amain() -> int:
    ld = await create_using_usbmux()
    hits: list[str] = []
    total = 0
    try:
        async with SyslogService(ld) as svc:
            end = time.monotonic() + 15
            async for line in svc.watch():
                total += 1
                text = str(line)
                if any(p in text for p in PATTERNS):
                    hits.append(text)
                if time.monotonic() > end:
                    break
    finally:
        await ld.close()
    stamp = C.stamp()
    out = C.LOGS / f"activation-watch-{stamp}.jsonl"
    out.write_text("\n".join(json.dumps({"line": h}) for h in hits), encoding="utf-8")
    print(f"lines={total} hits={len(hits)} -> {out}")
    for h in hits[-60:]:
        print("  " + h[:240])
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(amain()))
