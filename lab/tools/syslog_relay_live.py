"""Live: stream com.apple.syslog_relay while driving mobileactivationd.

Purpose: capture the daemon's *own* log output (it logs via _syslog, which the
unified-log stream we used earlier did not carry) while we send it each
recognized activation command, so static route conclusions can be checked
against live behaviour in one window.

Read-only commands only: GetActivationState / CreateActivationInfo /
CreateTunnel1SessionInfo / HandleActivationInfo (empty) / Deactivate.
"""
from __future__ import annotations

import asyncio
import json
import time
import warnings
from pathlib import Path

warnings.filterwarnings("ignore")

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.mobile_activation import (  # noqa: E402
    MobileActivationService,
)
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

OUT = Path("lab/logs")

COMMANDS = [
    ("GetActivationStateRequest", ""),
    ("CreateActivationInfoRequest", ""),
    ("CreateTunnel1SessionInfoRequest", ""),
    ("CreateTunnel1ActivationInfoRequest", ""),
    ("HandleActivationInfoRequest", ""),
    ("HandleActivationInfoWithSessionRequest", ""),
    ("DeactivateRequest", ""),
]

# lines worth keeping even if they do not mention the daemon image
KEEP = (
    "mobileactivation", "activation", "hactivation", "brick", "migration",
    "lockdownd", "Setup", "FairPlay", "nonce", "record",
)


async def main() -> int:
    d = await create_using_usbmux()
    ts = time.strftime("%Y%m%d-%H%M%S")
    logfile = OUT / f"syslog-relay-live-{ts}.jsonl"
    OUT.mkdir(parents=True, exist_ok=True)

    lines: list[str] = []
    stop = asyncio.Event()

    async def pump():
        svc = SyslogService(d)
        try:
            async for line in svc.watch():
                lines.append(line if isinstance(line, str) else repr(line))
                if stop.is_set():
                    break
        except Exception as e:  # noqa: BLE001
            lines.append(f"<syslog stream ended: {type(e).__name__}: {e}>")

    task = asyncio.create_task(pump())
    await asyncio.sleep(3)          # baseline before we poke the daemon

    results = {}
    ma = MobileActivationService(d)
    for cmd, val in COMMANDS:
        try:
            r = await ma.send_command(cmd, val)
            results[cmd] = {"ok": True, "resp": repr(r)[:400]}
            print(f"  {cmd} -> {results[cmd]['resp']}")
        except Exception as e:  # noqa: BLE001
            results[cmd] = {"ok": False, "err": f"{type(e).__name__}: {e}"}
            print(f"  {cmd} -> ERR {results[cmd]['err']}")
        await asyncio.sleep(0.6)

    await asyncio.sleep(3)          # let the daemon finish logging
    stop.set()
    await asyncio.sleep(1.0)
    task.cancel()
    try:
        await task
    except (asyncio.CancelledError, Exception):  # noqa: BLE001
        pass

    with logfile.open("w", encoding="utf-8") as f:
        for ln in lines:
            f.write(ln + "\n")

    print(f"\ncaptured {len(lines)} syslog lines -> {logfile}")

    # --- filter ----------------------------------------------------------
    hits = [ln for ln in lines if any(k.lower() in ln.lower() for k in KEEP)]
    print(f"{len(hits)} lines matched activation-related keywords")
    for ln in hits[:80]:
        print("   ", ln[:220])

    # image breakdown
    imgs: dict[str, int] = {}
    for ln in lines:
        if "image=" in ln:
            im = ln.split("image=", 1)[1].split()[0].strip(".,")
            imgs[im] = imgs.get(im, 0) + 1
    top = sorted(imgs.items(), key=lambda kv: -kv[1])[:25]
    print("\ntop images:")
    for im, c in top:
        print(f"   {c:6d}  {im}")

    summary = {
        "ts": ts,
        "total_lines": len(lines),
        "keyword_hits": len(hits),
        "commands": results,
        "top_images": top,
        "mobileactivationd_lines": sum(1 for ln in lines if "mobileactivationd" in ln),
    }
    sp = OUT / f"syslog-relay-live-{ts}.summary.json"
    sp.write_text(json.dumps(summary, indent=2), encoding="utf-8")
    print(f"\nwrote {sp}")
    print(f"mobileactivationd lines: {summary['mobileactivationd_lines']}")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
