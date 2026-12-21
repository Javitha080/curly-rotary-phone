"""Wi-Fi state capture: local IPv4s in flow tuples and DHCP/SSID lines.

20 s of syslog; prints every distinct local-looking address and any lines that
name DHCP/SSID/router/address. Used to locate the phone on the LAN after the
operator connected it to the same network.

Evidence: lab/logs/wifi-state-<stamp>.jsonl
"""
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

IPV4 = re.compile(r"\b(\d{1,3}(?:\.\d{1,3}){3})\b")
TUPLE = re.compile(r"(\d{1,3}(?:\.\d{1,3}){3}):(\d+)<->")
KEYS = ("DHCP", "dhcp", "SSID", "ssid", "BSSID", "bssid", "router", "Router",
        "IPv4", "address", "Address", "lease", "Lease", "en0")


async def amain() -> int:
    ld = await create_using_usbmux()
    rows: list[str] = []
    addrs: collections.Counter = collections.Counter()
    try:
        async with SyslogService(ld) as svc:
            end = time.monotonic() + 20
            async for line in svc.watch():
                text = str(line)
                if TUPLE.search(text) or any(k in text for k in KEYS):
                    if TUPLE.search(text) and "en0" in text:
                        rows.append(text)
                    elif TUPLE.search(text):
                        rows.append(text)
                for m in IPV4.finditer(text):
                    a = m.group(1)
                    if a.startswith(("10.", "192.168.", "172.")) and not a.endswith((".0", ".255")):
                        addrs[a] += 1
                if time.monotonic() > end:
                    break
    finally:
        await ld.close()
    stamp = C.stamp()
    out = C.LOGS / f"wifi-state-{stamp}.jsonl"
    out.write_text("\n".join(json.dumps({"line": r}) for r in rows), encoding="utf-8")
    print("address counts:", dict(addrs.most_common(10)))
    print(f"rows={len(rows)} -> {out}")
    seen = set()
    for r in rows:
        body = r.split(">: ", 1)[-1][:220]
        if body in seen:
            continue
        seen.add(body)
        print("  " + body)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
