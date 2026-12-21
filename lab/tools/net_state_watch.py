"""Short syslog capture of the device's network state (Wi-Fi, en0, captive)."""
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

PATTERNS = ("en0", "en1", "Wi-Fi", "wifi", "CaptiveNetwork", "captive", "networkd",
            "IPConfiguration", "SSID", "dhcp", "DHCP", "internet", "Online", "offline")


async def amain() -> int:
    ld = await create_using_usbmux()
    hits: list[str] = []
    total = 0
    try:
        async with SyslogService(ld) as svc:
            end = time.monotonic() + 10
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
    out = C.LOGS / f"netstate-{stamp}.jsonl"
    out.write_text("\n".join(json.dumps({"line": h}) for h in hits), encoding="utf-8")
    print(f"lines={total} hits={len(hits)} -> {out}")
    for h in hits[-40:]:
        print("  " + h[:220])
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(amain()))
