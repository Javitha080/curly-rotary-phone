"""Live syslog + TCP poke to identify owners of 49152/57498 on the current LAN IP.

usage: py port_owner_live.py [host] [seconds]
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import socket
import struct
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

HOST = sys.argv[1] if len(sys.argv) > 1 else "192.168.8.102"
SECS = float(sys.argv[2]) if len(sys.argv) > 2 else 18.0
PORTS = (49152, 57498, 62078)
KEEP = ("49152", "57498", "62078", "rapport", "remoted", "lockdown", "tunnel", "rsd",
        "airplay", "companion", "accept", "connection", "pairing", "mobileactivation",
        "xpc", "usbmux", "nehelper", "sharingd", "wifid", "networkd", "symptomsd")


def poke(port: int, payload: bytes | None, wait: float = 1.0) -> str:
    t0 = time.time()
    try:
        s = socket.create_connection((HOST, port), timeout=4)
    except OSError as e:
        return f"connect_failed:{e}"
    note = f"connect@{time.time()-t0:.3f}"
    try:
        if payload:
            s.sendall(payload)
            note += "+sent"
        s.settimeout(wait)
        try:
            d = s.recv(512)
            note += f",rx={len(d)}B"
            if d:
                note += f" {d[:32]!r}"
        except socket.timeout:
            note += ",timeout"
        except ConnectionResetError:
            note += ",rst"
    except OSError as e:
        note += f",err={type(e).__name__}"
    finally:
        s.close()
    return note


def h(t: int, n: int, e: int = 0) -> bytes:
    return struct.pack("<QQ", (t & 0xFF) | ((e & 0xFF) << 8), n)


async def main() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux()
    lines: list[str] = []
    stop = asyncio.Event()
    t0 = time.time()

    async def reader() -> None:
        try:
            async with SyslogService(ld) as svc:
                async for line in svc.watch():
                    lines.append(str(line))
                    if stop.is_set():
                        break
        except asyncio.CancelledError:
            raise
        except Exception as e:  # noqa: BLE001
            lines.append(f"<syslog ended {type(e).__name__}: {e}>")

    task = asyncio.create_task(reader())
    await asyncio.sleep(2.5)
    print(f"[*] baseline lines={len(lines)}")
    results = {}
    probes = [
        ("49152-idle", 49152, None),
        ("49152-hdr0len0", 49152, h(0, 0)),
        ("49152-hdr1len0", 49152, h(1, 0)),
        ("49152-hdr0len1", 49152, h(0, 1) + b"A"),
        ("57498-idle", 57498, None),
        ("57498-hdr0len0", 57498, h(0, 0)),
        ("57498-rand", 57498, b"\x00" * 16),
    ]
    for tag, port, payload in probes:
        marker = f"=== {tag} {time.time()-t0:.2f}s ==="
        lines.append(marker)
        r = await asyncio.get_event_loop().run_in_executor(None, poke, port, payload, 1.0)
        lines.append(f"RESULT {tag}: {r}")
        print(f"  {tag}: {r}")
        await asyncio.sleep(0.7)
    await asyncio.sleep(3.0)
    stop.set()
    await asyncio.sleep(0.5)
    task.cancel()
    try:
        await task
    except (asyncio.CancelledError, Exception):  # noqa: BLE001
        pass
    try:
        await ld.close()
    except Exception:  # noqa: BLE001
        pass
    stamp = C.stamp()
    out = C.LOGS / f"port-owner-live-{stamp}.jsonl"
    out.write_text("\n".join(lines) + "\n", encoding="utf-8", errors="replace")
    print(f"[*] lines={len(lines)} -> {out}")
    print("\n-- RESULT lines --")
    for l in lines:
        if l.startswith("RESULT ") or l.startswith("=== "):
            print(l)
    print("\n-- matched lines (post-baseline) --")
    # find first marker
    idx = next((i for i, l in enumerate(lines) if l.startswith("=== ")), 0)
    post = lines[idx:]
    for l in post:
        if l.startswith(("RESULT ", "===")):
            continue
        if any(k.lower() in l.lower() for k in KEEP):
            print("  " + l[:260])
    imgs = {}
    for l in post:
        if "image=" in l:
            im = l.split("image=", 1)[1].split()[0].strip(".,")
            imgs[im] = imgs.get(im, 0) + 1
    print("\n-- post images --")
    for im, c in sorted(imgs.items(), key=lambda kv: -kv[1])[:25]:
        print(f"  {c:5d} {im}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
