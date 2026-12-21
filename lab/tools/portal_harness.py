"""C2 one-command captive-portal harness.

Raises the iPhone's captive-portal sheet on demand and proves rendering /
JavaScript execution in the sheet's WebKit process, with USB syslog
verification.

    python lab/tools/portal_harness.py                 # phase 1: benign landing
    python lab/tools/portal_harness.py --landing jscheck   # phase 2: broken JS API

What it does, in order:
  1. Preflight: elevation check (ports 53/80 need admin on Windows), phone
     presence via ping + ARP (re-measures the phone IP from its pinned MAC
     94:5c:9a:8b:83:03), port bind test.
  2. Starts portal_rig's DNS (every A answer -> 192.168.8.166) and HTTP :80
     (probe paths -> 302, non-"Success" body on /hotspot-detect.html).
  3. Starts a USB syslog stream (pymobiledevice3 com.apple.syslog_relay)
     filtered to CaptiveNetworkSupport / CaptivePortal / WebSheet lines,
     mirrored to lab/logs/portal-syslog-<stamp>.txt.
  4. Prints operator instructions: trigger (toggle the AP, or toggle the
     phone's Wi-Fi, or wait for the periodic probe), then confirm the sheet.

Evidence (all under lab/logs/):
  portal-<stamp>.jsonl            DNS + HTTP + beacon events (portal_rig)
  portal-syslog-<stamp>.txt       filtered Captive*/WebSheet syslog lines
  portal-harness-<stamp>.json     end-of-run summary

No exploits, no credential forms, no writes to the device.
"""
from __future__ import annotations

import argparse
import asyncio
import json
import pathlib
import re
import socket
import subprocess
import sys
import threading
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import portal_rig  # noqa: E402  (same-directory module)

PHONE_MAC = "94-5c-9a-8b-83-03"
PHONE_MAC_ALT = "94:5c:9a:8b:83:03"
SYSLOG_FILTER = re.compile(
    r"CaptiveNetworkSupport|CaptivePortal|WebSheet|hotspot-detect|"
    r"captive\.apple|CNSPortal|captive portal", re.I)
SUMMARY: dict = {}


def log(msg: str) -> None:
    print(f"[harness {time.strftime('%H:%M:%S')}] {msg}", flush=True)


def is_elevated() -> bool:
    try:
        import ctypes
        return bool(ctypes.windll.shell32.IsUserAnAdmin())
    except Exception:
        return False


def portBindable(port: int) -> bool:
    s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    try:
        s.bind(("0.0.0.0", port))
        return True
    except OSError:
        return False
    finally:
        s.close()


def find_phone_ip() -> str | None:
    """Ping the two historically-seen IPs, then read the ARP table for the
    pinned MAC. Returns the phone's current LAN IP or None."""
    for ip in ("192.168.8.102", "192.168.8.108"):
        try:
            subprocess.run(["ping", "-n", "1", "-w", "1000", ip],
                           capture_output=True, timeout=5)
        except Exception:
            pass
    try:
        out = subprocess.run(["arp", "-a"], capture_output=True,
                             text=True, timeout=10).stdout
    except Exception:
        return None
    for line in out.splitlines():
        low = line.lower()
        if PHONE_MAC in low or PHONE_MAC_ALT in low:
            m = re.search(r"(\d+\.\d+\.\d+\.\d+)", line)
            if m:
                return m.group(1)
    return None


def start_syslog(stamp: str, stop: threading.Event) -> threading.Thread:
    out_path = (pathlib.Path(__file__).resolve().parents[2]
                / "lab" / "logs" / f"portal-syslog-{stamp}.txt")
    matches = {"n": 0}

    def worker() -> None:
        try:
            from pymobiledevice3.lockdown import create_using_usbmux
            from pymobiledevice3.services.syslog import SyslogService
        except Exception as e:  # pragma: no cover
            log(f"syslog: pymobiledevice3 unavailable ({e}); "
                "continuing without syslog verification")
            return

        async def run() -> None:
            lockdown = await create_using_usbmux()
            svc = SyslogService(lockdown)
            log(f"syslog: streaming ({svc.SERVICE_NAME}) -> {out_path.name}")
            with out_path.open("a", encoding="utf-8") as fh:
                async for line in svc.watch():
                    if stop.is_set():
                        break
                    if isinstance(line, bytes):
                        line = line.decode("utf-8", "replace")
                    if SYSLOG_FILTER.search(line):
                        matches["n"] += 1
                        SUMMARY["syslog_matches"] = matches["n"]
                        print(f"[syslog] {line}", flush=True)
                        fh.write(line + "\n")
                        fh.flush()

        try:
            asyncio.run(run())
        except Exception as e:
            if not stop.is_set():
                log(f"syslog: stream ended ({type(e).__name__}: {e})")

    t = threading.Thread(target=worker, daemon=True)
    t.start()
    return t


def print_instructions(landing: str, phone_ip: str | None) -> None:
    urls = f"http://{portal_rig.HOST_IP}"
    print()
    print("=" * 66)
    print(" OPERATOR STEPS")
    print("=" * 66)
    print(f" 1. Trigger a captive probe, one of:")
    print(f"      - toggle the AP (router) off/on, or")
    print(f"      - on the phone: Settings > Wi-Fi > toggle off/on, or")
    print(f"      - wait for the periodic probe (watch the console below)")
    print(f" 2. Probe path answered: 302 -> {urls}/{landing} "
          f"(landing = {landing})")
    if landing == "benign":
        print(f" 3. When the sheet appears, confirm it renders the benign "
              f"page:")
        print(f"      marker text: 'PORTAL-RIG BENIGN RENDER OK'")
        print(f"    (no JavaScript on this page - rendering alone is proof)")
        print(f" 4. Done? Ctrl+C, then run phase 2:")
        print(f"      python lab/tools/portal_harness.py --landing jscheck")
    elif landing == "jscheck":
        print(f" 3. When the sheet appears, confirm the status box changed")
        print(f"    from 'JS NOT YET RUN' to:")
        print(f"      'JS RAN - broken API error: TypeError: ...'")
        print(f"    That proves JS executed AND the broken API threw.")
        print(f"    Server-side twin: a /beacon?js=1&err=... line in the log.")
    else:
        print(f" 3. Confirm the instrumented portal page renders and "
              f"beacons its UA.")
    print(f" 5. Watch for [syslog] CaptiveNetworkSupport / CaptivePortal "
          f"lines.")
    if phone_ip:
        print(f" Phone IP (ARP, MAC {PHONE_MAC_ALT}): {phone_ip}")
    else:
        print(f" Phone NOT seen in ARP yet - if no DNS queries arrive from "
              f"the phone:")
        print(f"   the phone is using the router's DNS; set it manually on "
              f"the phone")
        print(f"   (Wi-Fi > (i) > Configure DNS > Manual > "
              f"{portal_rig.HOST_IP}) or")
        print(f"   make the AP hand out {portal_rig.HOST_IP} as DNS.")
    print("=" * 66)
    print(f" Landing pages: {urls}/benign  {urls}/jscheck  {urls}/portal")
    print(f" Local test:    nslookup captive.apple.com {portal_rig.HOST_IP}"
          f"  (from this PC)")
    print(f" Ctrl+C stops and writes the summary.")
    print("=" * 66)
    print(flush=True)


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--stamp", default=time.strftime("%Y%m%d-%H%M%S"))
    ap.add_argument("--landing", choices=("benign", "portal", "jscheck"),
                    default="benign")
    ap.add_argument("--no-syslog", action="store_true")
    args = ap.parse_args()

    log_dir = pathlib.Path(__file__).resolve().parents[2] / "lab" / "logs"
    log_dir.mkdir(parents=True, exist_ok=True)

    # -- preflight ----------------------------------------------------------
    if sys.platform == "win32" and not is_elevated():
        log("not elevated - Windows allows unprivileged binds of 53/80 "
            "(verified this host); portBindable below is the real test")
    for port in (53, 80):
        if not portBindable(port):
            log(f"port {port} bind FAILED (in use or not permitted). "
                f"Stop whatever holds it (netstat -ano | findstr :{port})")
            return 2
    phone_ip = find_phone_ip()
    log(f"phone IP: {phone_ip or 'not in ARP yet'}")

    # -- rig ----------------------------------------------------------------
    portal_rig.LANDING = args.landing
    portal_rig.LOG_PATH = log_dir / f"portal-{args.stamp}.jsonl"
    stop = threading.Event()
    dns_t = threading.Thread(target=portal_rig.dns_loop, args=(stop,),
                             daemon=True)
    dns_t.start()
    from http.server import ThreadingHTTPServer
    srv = ThreadingHTTPServer(("0.0.0.0", 80), portal_rig.Handler)
    threading.Thread(target=srv.serve_forever, daemon=True).start()
    log(f"DNS + HTTP listening (landing={args.landing})")
    if not args.no_syslog:
        start_syslog(args.stamp, stop)

    print_instructions(args.landing, phone_ip)

    SUMMARY.update({"stamp": args.stamp, "landing": args.landing,
                    "phone_ip": phone_ip, "started": time.time(),
                    "syslog_matches": 0})
    try:
        while True:
            time.sleep(1)
            if SUMMARY["syslog_matches"] and "sheet_hint" not in SUMMARY:
                SUMMARY["sheet_hint"] = (
                    "Captive*/WebSheet syslog activity seen - check the "
                    "phone screen now")
                log(SUMMARY["sheet_hint"])
    except KeyboardInterrupt:
        pass
    finally:
        stop.set()
        srv.shutdown()
        SUMMARY["ended"] = time.time()
        summary_path = log_dir / f"portal-harness-{args.stamp}.json"
        summary_path.write_text(json.dumps(SUMMARY, indent=2),
                                encoding="utf-8")
        log(f"summary -> {summary_path}")
        log(f"events   -> {portal_rig.LOG_PATH.name}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
