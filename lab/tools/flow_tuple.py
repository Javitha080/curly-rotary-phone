"""Capture 20 s of syslog and extract the device's local IPv4 addresses from flow tuples."""
from __future__ import annotations

import asyncio
import collections
import json
import pathlib
import re
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

TUPLE = re.compile(r"(\d{1,3}(?:\.\d{1,3}){3}):(\d+)<->")
LOCAL = re.compile(r"\b(?:en0|en1)\b")


async def amain() -> int:
    ld = await create_using_usbmux()
    rows: list[str] = []
    addrs: collections.Counter = collections.Counter()
    try:
        async with SyslogService(ld) as svc:
            end = time.monotonic() + 20
            async for line in svc.watch():
                text = str(line)
                for m in TUPLE.finditer(text):
                    addr = m.group(1)
                    if addr.startswith(("10.", "192.168.", "172.")):
                        addrs[addr] += 1
                if TUPLE.search(text) or "en0" in text:
                    rows.append(text)
                if time.monotonic() > end:
                    break
    finally:
        await ld.close()
    stamp = C.stamp()
    out = C.LOGS / f"flowtuple-{stamp}.jsonl"
    out.write_text("\n".join(json.dumps({"line": r}) for r in rows), encoding="utf-8")
    print("address counts:", dict(addrs.most_common(8)))
    print(f"rows={len(rows)} -> {out}")
    for r in rows[:12]:
        print("  " + r[:200])
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(amain()))
