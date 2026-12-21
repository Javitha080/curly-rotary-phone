"""Self-test for the captive-portal rig without needing privileged ports.

Runs portal_rig's DNS on 5353 and HTTP on 127.0.0.1:8080 (no elevation
required), then asserts every behavior the C2 harness depends on:

  1. DNS: captive.apple.com A  -> 192.168.8.166
  2. HTTP: /hotspot-detect.html -> 302, body != "Success", Location -> landing
  3. HTTP: /library/test/success -> 302 (probe family)
  4. /benign  -> 200, marker text present, contains no <script>
  5. /jscheck -> 200, broken-API call + "JS NOT YET RUN" status present
  6. /beacon  -> 200 (server-side JS proof endpoint answers)
  7. --syslog: stream com.apple.syslog_relay for N seconds and report line
     count (device must be attached via USB); skipped with a note if not.

Usage:
    python lab/tools/portal_selftest.py            # network checks only
    python lab/tools/portal_selftest.py --syslog 5 # + syslog smoke test

Exit code 0 = all executed checks passed.
"""
from __future__ import annotations

import argparse
import http.client
import re
import socket
import struct
import sys
import pathlib
import threading
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import portal_rig  # noqa: E402

FAILURES: list[str] = []


def check(name: str, ok: bool, detail: str = "") -> None:
    print(f"  [{'PASS' if ok else 'FAIL'}] {name}" +
          (f" -- {detail}" if detail else ""), flush=True)
    if not ok:
        FAILURES.append(name)


def dns_query(name: str, server: str, port: int, timeout: float = 3.0) -> bytes:
    tid = b"\x12\x34"
    flags = b"\x01\x00"
    counts = struct.pack(">HHHH", 1, 0, 0, 0)
    q = b"".join(bytes([len(l)]) + l.encode() for l in name.split("."))
    q += b"\x00" + struct.pack(">HH", 1, 1)
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    sock.settimeout(timeout)
    try:
        sock.sendto(tid + flags + counts + q, (server, port))
        data, _ = sock.recvfrom(4096)
        return data
    finally:
        sock.close()


def http_get(path: str, port: int, host: str = "127.0.0.1",
             timeout: float = 3.0) -> tuple[int, dict, bytes]:
    conn = http.client.HTTPConnection(host, port, timeout=timeout)
    try:
        conn.request("GET", path)
        resp = conn.getresponse()
        body = resp.read()
        headers = {k.lower(): v for k, v in resp.getheaders()}
        return resp.status, headers, body
    finally:
        conn.close()


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--syslog", type=int, default=0, metavar="SECONDS",
                    help="also smoke-test the USB syslog stream for N seconds")
    ap.add_argument("--landing", default="benign",
                    choices=("benign", "portal", "jscheck"))
    args = ap.parse_args()

    portal_rig.LANDING = args.landing
    stop = threading.Event()
    # NOTE: deliberately NOT port 5353 (mDNS/Bonjour reserved): on Windows
    # SO_REUSEADDR lets a pre-existing mDNSResponder socket win the unicast.
    threading.Thread(target=portal_rig.dns_loop, args=(stop, 1053),
                     daemon=True).start()
    from http.server import ThreadingHTTPServer
    srv = ThreadingHTTPServer(("127.0.0.1", 8080), portal_rig.Handler)
    threading.Thread(target=srv.serve_forever, daemon=True).start()
    time.sleep(0.3)
    print(f"rig up: dns :1053, http :8080, landing={args.landing}")

    # 1. DNS
    try:
        resp = dns_query("captive.apple.com", "127.0.0.1", 1053)
        rcode = resp[3] & 0x0F
        answers = struct.unpack(">H", resp[6:8])[0]
        rdata = resp[-4:]
        check("DNS captive.apple.com -> 192.168.8.166",
              rcode == 0 and answers >= 1 and
              rdata == socket.inet_aton(portal_rig.HOST_IP),
              f"rcode={rcode} answers={answers} rdata="
              f"{socket.inet_ntoa(rdata) if len(rdata) == 4 else rdata!r}")
    except Exception as e:
        check("DNS captive.apple.com -> 192.168.8.166", False, repr(e))

    # 2. hotspot-detect: 302, body that is NOT "Success" (tag-stripped),
    #    Location to the landing page we control
    try:
        st, hdr, body = http_get("/hotspot-detect.html", 8080)
        loc = hdr.get("location", "")
        stripped = re.sub(rb"<[^>]+>", b"", body).strip().lower()
        check("/hotspot-detect.html 302 -> landing, body != Success",
              st == 302 and f"/{args.landing}" in loc and
              stripped != b"success",
              f"status={st} location={loc} stripped_body={stripped!r}")
    except Exception as e:
        check("/hotspot-detect.html 302 -> landing, body != Success",
              False, repr(e))

    # 3. probe family
    try:
        st, hdr, _ = http_get("/library/test/success", 8080)
        check("/library/test/success 302",
              st == 302 and f"/{args.landing}" in hdr.get("location", ""),
              f"status={st} location={hdr.get('location')}")
    except Exception as e:
        check("/library/test/success 302", False, repr(e))

    # 4. benign page
    try:
        st, _, body = http_get("/benign", 8080)
        check("/benign renders, no JS",
              st == 200 and b"PORTAL-RIG BENIGN RENDER OK" in body
              and b"<script" not in body.lower(),
              f"status={st}")
    except Exception as e:
        check("/benign renders, no JS", False, repr(e))

    # 5. jscheck page
    try:
        st, _, body = http_get("/jscheck", 8080)
        check("/jscheck has broken API + status box",
              st == 200 and b"__portal_rig_no_such_api__" in body
              and b"JS NOT YET RUN" in body,
              f"status={st}")
    except Exception as e:
        check("/jscheck has broken API + status box", False, repr(e))

    # 6. beacon endpoint
    try:
        st, _, _ = http_get("/beacon?js=1&err=TypeError", 8080)
        check("/beacon answers 200", st == 200, f"status={st}")
    except Exception as e:
        check("/beacon answers 200", False, repr(e))

    # 7. optional syslog smoke test
    if args.syslog > 0:
        try:
            from pymobiledevice3.lockdown import create_using_usbmux
            from pymobiledevice3.services.syslog import SyslogService

            async def stream(seconds: int) -> int:
                lockdown = await create_using_usbmux()
                svc = SyslogService(lockdown)
                n = 0
                deadline = time.monotonic() + seconds
                async for line in svc.watch():
                    n += 1
                    if time.monotonic() >= deadline:
                        break
                return n

            import asyncio
            n = asyncio.run(stream(args.syslog))
            check(f"syslog streams ({n} lines in {args.syslog}s)",
                  n > 0, f"lines={n}")
        except Exception as e:
            check(f"syslog streams", False, repr(e))

    stop.set()
    srv.shutdown()
    print()
    if FAILURES:
        print(f"RESULT: {len(FAILURES)} FAILED -> {FAILURES}")
        return 1
    print("RESULT: all checks passed")
    return 0


if __name__ == "__main__":
    sys.exit(main())
