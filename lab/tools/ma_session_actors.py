"""Who asks mobileactivationd to create tunnel sessions?

Captures 15 s of syslog and prints the complete 'Session creation requested by'
lines with the requester identity, plus any activation-state transitions.

Evidence: lab/logs/ma-session-actors-<stamp>.jsonl
"""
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

NEEDLES = ("Session creation requested by", "createTunnelNSessionInfo",
           "ActivationState", "activation state", "Albert", "deviceActivation",
           "drmHandshake", "Activated", "Unactivated", "postponement")


async def amain() -> int:
    ld = await create_using_usbmux()
    stamp = C.stamp()
    rows: list[str] = []
    try:
        async with SyslogService(ld) as svc:
            end = time.monotonic() + 15
            async for line in svc.watch():
                text = str(line)
                if "mobileactivationd" in text and any(n in text for n in NEEDLES):
                    rows.append(text)
                if time.monotonic() > end:
                    break
    finally:
        await ld.close()
    out = C.LOGS / f"ma-session-actors-{stamp}.jsonl"
    out.write_text("\n".join(json.dumps({"line": r}) for r in rows), encoding="utf-8")
    print(f"rows={len(rows)} -> {out}")
    seen = set()
    for r in rows:
        body = r.split(">: ", 1)[-1]
        key = body[:150]
        if key in seen:
            continue
        seen.add(key)
        print("  " + body[:320])
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
