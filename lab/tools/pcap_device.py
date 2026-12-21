"""Capture the device's own network traffic via pcapd over USB.

pcapd runs on the phone, so this sees device traffic without Wi-Fi monitor
mode, ARP spoofing, or router access. Output is pcapng, readable in Wireshark
or tshark.

Examples:
    python lab/tools/pcap_device.py --duration 30
    python lab/tools/pcap_device.py --duration 30 --process mobileactivationd
    python lab/tools/pcap_device.py --duration 30 --interface en0
    python lab/tools/pcap_device.py --count 500 --out lab/captures/probe.pcapng

Note: on an unactivated device pcapd is one of the exposed services, so this
works before Setup completes.
"""
from __future__ import annotations

import argparse
import asyncio
import pathlib
import sys
from collections import Counter

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402


async def run(args) -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.pcapd import PcapdService

    C.ensure_dirs()
    out = pathlib.Path(args.out) if args.out else C.CAPTURES / f"device-{C.stamp()}.pcapng"
    out.parent.mkdir(parents=True, exist_ok=True)

    ld = await create_using_usbmux()
    svc = PcapdService(ld)
    await svc.connect()

    packet_count = 0
    by_proc: Counter[str] = Counter()
    by_iface: Counter[str] = Counter()
    started = C.now_iso()
    trigger_task = None
    if args.trigger:
        trigger_task = asyncio.create_task(
            C.run_trigger(args.trigger, args.trigger_delay, label="trigger")
        )

    async def counted():
        nonlocal packet_count
        async for pkt in svc.watch(
            packets_count=args.count,
            process=args.process or None,
            interface_name=args.interface or None,
        ):
            packet_count += 1
            comm = getattr(pkt, "comm", "") or "?"
            iface = getattr(pkt, "interface_name", "") or "?"
            by_proc[comm] += 1
            by_iface[iface] += 1
            if packet_count % 100 == 0:
                print(f"[*] {packet_count} packets...", flush=True)
            yield pkt

    try:
        with out.open("wb") as f:
            try:
                await asyncio.wait_for(svc.write_to_pcap(f, counted()), timeout=args.duration)
            except asyncio.TimeoutError:
                pass
    finally:
        if trigger_task is not None and not trigger_task.done():
            trigger_task.cancel()
        try:
            await svc.close()
        except Exception:
            pass
        try:
            await ld.close()
        except Exception:
            pass

    size = out.stat().st_size if out.exists() else 0
    print(f"[*] started {started}, packets={packet_count}, file={out} ({C.fmt_bytes(size)})")
    if by_proc:
        print("[*] top processes:")
        for name, n in by_proc.most_common(10):
            print(f"    {n:>6}  {name}")
    if by_iface:
        print("[*] interfaces: " + ", ".join(f"{k}={v}" for k, v in by_iface.most_common()))
    print(f"[*] open with: \"C:\\Program Files\\Wireshark\\tshark.exe\" -r \"{out}\" -V")
    return 0


def main() -> int:
    C.setup_console()
    ap = argparse.ArgumentParser(description="Device pcapd capture over USB")
    ap.add_argument("--duration", type=float, default=30.0)
    ap.add_argument("--count", type=int, default=-1, help="stop after N packets (-1: until duration)")
    ap.add_argument("--process", default="", help="only packets from this process name/PID")
    ap.add_argument("--interface", default="", help="only this interface (en0, pdp_ip0, en)")
    ap.add_argument("--out", default=None)
    ap.add_argument("--trigger", default="", help="shell command to run mid-capture")
    ap.add_argument("--trigger-delay", type=float, default=3.0)
    args = ap.parse_args()
    return asyncio.run(run(args))


if __name__ == "__main__":
    raise SystemExit(main())
