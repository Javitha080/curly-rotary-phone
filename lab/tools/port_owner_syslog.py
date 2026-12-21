"""Identify owners of TCP 49152 / 57498 / 62078 by watching syslog while poking.

Method: stream com.apple.syslog_relay (proven channel), then for each port:
  connect, send probe bytes, close. The accepting daemon logs the event
  (image= field) -> port owner identified from the device's own log.

Probes are read-only connection attempts; no protocol state is changed.

Evidence: lab/logs/port_owner_syslog.txt + lab/logs/port-owner-*.jsonl
"""
from __future__ import annotations

import asyncio
import time
import warnings
from pathlib import Path

warnings.filterwarnings("ignore")

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

OUT = Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs")
HOST = "192.168.8.102"
PORTS = (49152, 57498, 62078)

# log lines that would name a port owner or connection event
KEEP = (
    "49152", "57498", "62078", "rapport", "remoted", "lockdown",
    "tunnel", "rsd", "airplay", "companion", "accept", "connection",
    "pairing", "mobileactivation", "xpc", "usbmux",
)


async def poke(port: int, payload: bytes | None) -> str:
    """Connect to port, optionally send payload, return observed behavior."""
    import socket

    try:
        s = await asyncio.wait_for(
            asyncio.get_event_loop().run_in_executor(
                None, lambda: socket.create_connection((HOST, port), timeout=5)
            ),
            timeout=8,
        )
    except Exception as e:  # noqa: BLE001
        return f"connect FAILED {type(e).__name__}: {e}"
    note = "connected"
    try:
        if payload:
            s.sendall(payload)
            note += " +sent"
        s.settimeout(3.0)
        try:
            data = s.recv(1024)
            note += f" recv={len(data)}B"
        except socket.timeout:
            note += " recv=timeout"
        except ConnectionResetError:
            note += " recv=RST"
    except ConnectionResetError:
        note += " send=RST"
    except Exception as e:  # noqa: BLE001
        note += f" err={type(e).__name__}"
    finally:
        s.close()
    return note


async def main() -> int:
    d = await create_using_usbmux()
    ts = time.strftime("%Y%m%d-%H%M%S")
    OUT.mkdir(parents=True, exist_ok=True)
    logfile = OUT / f"port-owner-{ts}.jsonl"

    lines: list[str] = []
    stop = asyncio.Event()

    async def pump() -> None:
        svc = SyslogService(d)
        try:
            async for line in svc.watch():
                lines.append(line if isinstance(line, str) else repr(line))
                if stop.is_set():
                    break
        except Exception as e:  # noqa: BLE001
            lines.append(f"<syslog ended: {type(e).__name__}: {e}>")

    task = asyncio.create_task(pump())
    await asyncio.sleep(3)  # baseline

    # marker so we can split baseline vs poke window
    marker = f"=== POKING PORTS {ts} ==="
    lines.append(marker)
    print(marker)

    import plistlib

    results: dict[str, str] = {}
    # probes: banner-only, then data probe (bplist) per port
    for port in PORTS:
        r1 = await poke(port, None)
        print(f"  {port} banner: {r1}")
        results[f"{port}-banner"] = r1
        await asyncio.sleep(1.0)
        r2 = await poke(port, plistlib.dumps({}, fmt=plistlib.FMT_BINARY))
        print(f"  {port} bplist: {r2}")
        results[f"{port}-bplist"] = r2
        await asyncio.sleep(1.0)

    await asyncio.sleep(4)  # let daemons finish logging
    stop.set()
    await asyncio.sleep(1.0)
    task.cancel()
    try:
        await task
    except (asyncio.CancelledError, Exception):  # noqa: BLE001
        pass

    with logfile.open("w", encoding="utf-8", errors="replace") as f:
        for ln in lines:
            f.write(ln + "\n")

    # split at marker: only post-marker lines matter for ownership
    idx = lines.index(marker) if marker in lines else 0
    post = lines[idx + 1 :]

    hits = [ln for ln in post if any(k.lower() in ln.lower() for k in KEEP)]
    print(f"\ncaptured {len(lines)} lines ({len(post)} after poke) -> {logfile}")
    print(f"{len(hits)} post-poke lines matched keywords:")
    for ln in hits[:60]:
        print("   ", ln[:240])

    # image breakdown of post-poke lines
    imgs: dict[str, int] = {}
    for ln in post:
        if "image=" in ln:
            im = ln.split("image=", 1)[1].split()[0].strip(".,")
            imgs[im] = imgs.get(im, 0) + 1
    print("\npost-poke images:")
    for im, c in sorted(imgs.items(), key=lambda kv: -kv[1])[:30]:
        print(f"   {c:5d}  {im}")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
