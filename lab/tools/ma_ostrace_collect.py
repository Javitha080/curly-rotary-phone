"""Collect the device's persistent os_trace logarchive (R1nderPest 2.4 channel)
and raw-scan it for mobileactivationd startup dumps.

Purpose: read the UNCONDITIONAL `should_hactivate: %s` property dump that
main() emits at mobileactivationd start. syslog_relay is live-only and lost
the boot race twice; the /var/db/diagnostics archive persists across time,
so no race is needed.

Needles (bytes, case-sensitive):
  should_hactivate        -- THE flag dump (format 'should_hactivate: %s')
  ShouldHactivate         -- MG key, may appear in DeviceType init logs
  hactivate               -- broad sweep (covers '.hactivateoff', maLog lines)
  BrickState              -- brick dump lines
  Unbrick                 -- unbrick request logs
  mobileactivationd       -- CONTROL: proves mad output is in unified log

For each hit: dump +/-320 bytes of surrounding printable context.
"""
from __future__ import annotations

import os

import asyncio
import pathlib
import re
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

C.setup_console()

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
NEEDLES = [
    b"should_hactivate",
    b"ShouldHactivate",
    b"hactivate",
    b"BrickState",
    b"Unbrick",
    b"mobileactivationd",
]
PRINTABLE = re.compile(rb"[\x20-\x7e]{6,}")


def scan_tree(root: pathlib.Path, needles: list[bytes]) -> list[str]:
    out: list[str] = []
    files = [p for p in root.rglob("*") if p.is_file()]
    out.append(f"[scan] {len(files)} files under {root}")
    for path in files:
        try:
            data = path.read_bytes()
        except OSError as exc:
            out.append(f"[scan] skip {path.name}: {exc}")
            continue
        rel = path.relative_to(root)
        for needle in needles:
            start = 0
            while True:
                idx = data.find(needle, start)
                if idx < 0:
                    break
                lo = max(0, idx - 320)
                hi = min(len(data), idx + len(needle) + 320)
                chunk = data[lo:hi]
                runs = [m.group(0).decode("ascii", "replace") for m in PRINTABLE.finditer(chunk)]
                out.append(
                    f"[hit] needle={needle!r} file={rel} off=0x{idx:x} "
                    f"ctx={' | '.join(runs)[:900]}"
                )
                start = idx + len(needle)
    return out


async def main() -> int:
    C.ensure_dirs()
    stamp = C.stamp()
    out_dir = C.LOGS / f"ostrace-{stamp}.logarchive"
    report = C.LOGS / f"ostrace-{stamp}.txt"

    print(f"[*] connecting usbmux serial={UDID} USB ...", flush=True)
    from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
    from pymobiledevice3.services.os_trace import OsTraceService  # noqa: E402

    lockdown = await create_using_usbmux(serial=UDID, connection_type="USB")
    try:
        # Device clock = host - 13.5h; a 7-day host-time start covers >6 days
        # of device time, far beyond the last mad restart.
        start_time = int(time.time()) - 7 * 86400
        print(f"[*] CreateArchive start_time={start_time} (now-7d) ...", flush=True)
        t0 = time.time()
        service = OsTraceService(lockdown)
        await service.collect(out=str(out_dir), start_time=start_time)
        print(f"[+] collect done in {time.time() - t0:.1f}s", flush=True)
    finally:
        try:
            lockdown.close()
        except Exception:  # noqa: BLE001
            pass

    if not out_dir.exists():
        print("[!] archive dir missing", file=sys.stderr)
        return 2

    total = sum(p.stat().st_size for p in out_dir.rglob("*") if p.is_file())
    print(f"[+] archive extracted: {C.fmt_bytes(total)}", flush=True)

    lines = scan_tree(out_dir, NEEDLES)
    report.write_text("\n".join(lines) + "\n", encoding="utf-8")
    hits = [ln for ln in lines if ln.startswith("[hit]")]
    print(f"[+] scan: {len(hits)} hits -> {report}", flush=True)

    # Prioritized summary
    for key in (b"should_hactivate", b"ShouldHactivate", b"BrickState", b"Unbrick"):
        k = key.decode()
        matching = [ln for ln in hits if f"needle={key!r}" in ln]
        print(f"    {k}: {len(matching)} hit(s)", flush=True)
        for ln in matching[:5]:
            print("      " + ln[:400], flush=True)
    ctrl = [ln for ln in hits if "b'mobileactivationd'" in ln]
    print(f"    [control] mobileactivationd: {len(ctrl)} hit(s)", flush=True)
    for ln in ctrl[:3]:
        print("      " + ln[:400], flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
