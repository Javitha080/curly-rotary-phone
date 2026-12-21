"""Instrumented captive portal: DNS answers everything to this host; HTTP
redirects probe paths to a local page and logs every request verbatim.

Purpose: when the phone (re)joins Wi-Fi through the poisoned gateway, its
captive probe lands here. A 302 to /portal makes the Captive Network Assistant
(WebSheet) load our page, which reveals the WebSheet/WebKit User-Agent and
whether the pre-activation web sheet is reachable at this build.

No exploits, no credential forms. The page beacons its own UA back.

Usage:
    python portal_rig.py --stamp <stamp>
Evidence:
    lab/logs/portal-<stamp>.jsonl
"""
from __future__ import annotations

import argparse
import json
import pathlib
import socket
import struct
import sys
import threading
import time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

ROOT = pathlib.Path(__file__).resolve().parents[2]
LOG_LOCK = threading.Lock()
LOG_PATH: pathlib.Path | None = None
HOST_IP = "192.168.8.166"
# Probe redirect target: "benign" (phase 1, no JS), "jscheck" (phase 2,
# deliberately broken API), or "portal" (original instrumented page).
LANDING = "benign"

BENIGN_HTML = b"""<!doctype html><html><head><meta charset="utf-8">
<title>Network Sign-in</title>
<style>body{font:16px -apple-system,sans-serif;margin:2em;color:#111}</style>
</head><body>
<h2>Portal Rig &mdash; benign page</h2>
<p id="marker">PORTAL-RIG BENIGN RENDER OK (no JavaScript on this page).</p>
</body></html>"""

JSCHECK_HTML = b"""<!doctype html><html><head><meta charset="utf-8">
<title>JS Check</title>
<style>body{font:15px -apple-system,sans-serif;margin:1.5em;color:#111}
#status{font-size:1.15em;padding:.5em;background:#eee;white-space:pre-wrap}
#cap{font-size:.85em;color:#555;margin-top:1em;white-space:pre-wrap}</style>
</head><body>
<h2>Portal Rig &mdash; capability harvest + JS check</h2>
<div id="status">JS NOT YET RUN</div>
<div id="cap"></div>
<noscript><p>NO SCRIPT SUPPORT IN THIS CONTEXT</p></noscript>
<script>
(function () {
  var statusEl = document.getElementById('status');
  var capEl = document.getElementById('cap');
  function send(u) { try { fetch(u).catch(function () {}); } catch (e) {} }
  // 1) capability harvest: fixed-workload hot-loop timing + JIT-relevant APIs
  var t0 = performance.now();
  var s = 0;
  for (var i = 0; i < 5000000; i++) { s = (s + i) >>> 0; }
  var loopMs = Math.round((performance.now() - t0) * 10) / 10;
  var cap = {
    ua: navigator.userAgent,
    wasm: typeof WebAssembly,
    wasmValidate: (typeof WebAssembly !== 'undefined' &&
                   typeof WebAssembly.validate === 'function') + '',
    sab: typeof SharedArrayBuffer,
    bigint: typeof BigInt,
    ta: typeof Uint8Array,
    sc: typeof structuredClone,
    loop: loopMs,
    sum: s
  };
  capEl.textContent = 'WASM=' + cap.wasm + '  SAB=' + cap.sab +
                      '  loop=' + loopMs + 'ms\n' +
                      JSON.stringify(cap, null, 1);
  var q = Object.keys(cap).map(function (k) {
    return k + '=' + encodeURIComponent(cap[k]);
  }).join('&');
  send('/cap?' + q);
  // 2) stage=pre immediately before the deliberate break: if the process
  //    dies at/after the break, stage=post (2 s later) never arrives and
  //    the death is attributable to this window.
  send('/beacon?stage=pre');
  // 3) deliberately broken API = JS-RAN marker (throw is expected + caught)
  var err = 'none';
  try { window.__portal_rig_no_such_api__.deliberatelyBroken(); }
  catch (e) { err = e.name + ': ' + e.message; }
  statusEl.textContent = 'JS RAN - broken API error: ' + err;
  // 4) liveness re-beacon
  setTimeout(function () { send('/beacon?stage=post&loop=' + loopMs); }, 2000);
})();
</script>
</body></html>"""

PORTAL_HTML = b"""<!doctype html><html><head><meta charset="utf-8">
<title>Network Sign-in</title>
<style>body{font:16px -apple-system,sans-serif;margin:2em;color:#111}</style></head>
<body><h2>Network sign-in required</h2>
<p>This network requires acceptance before internet access is enabled.</p>
<form action="/accept" method="get"><button style="font-size:1.2em;padding:.6em 1.4em">Continue</button></form>
<script>
fetch('/beacon?ua=' + encodeURIComponent(navigator.userAgent) +
      '&lang=' + encodeURIComponent(navigator.language) +
      '&p=' + encodeURIComponent(location.href)).catch(function(){});
</script></body></html>"""


def log(obj: dict) -> None:
    obj = {"t": round(time.time(), 3), **obj}
    line = json.dumps(obj, ensure_ascii=False)
    with LOG_LOCK:
        print(line, flush=True)
        if LOG_PATH is not None:
            with LOG_PATH.open("a", encoding="utf-8") as fh:
                fh.write(line + "\n")


def parse_dns_name(data: bytes, offset: int):
    labels = []
    jumped = False
    orig = offset
    while True:
        if offset >= len(data):
            raise ValueError("overrun")
        length = data[offset]
        if length == 0:
            offset += 1
            break
        if length & 0xC0 == 0xC0:
            if offset + 1 >= len(data):
                raise ValueError("bad pointer")
            if not jumped:
                orig = offset + 2
                jumped = True
            offset = ((length & 0x3F) << 8) | data[offset + 1]
            continue
        offset += 1
        labels.append(data[offset:offset + length].decode("latin-1"))
        offset += length
    return ".".join(labels), (orig if jumped else offset)


def dns_loop(stop: threading.Event, port: int = 53) -> None:
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    sock.bind(("0.0.0.0", port))
    sock.settimeout(1.0)
    log({"ev": "dns_listen"})
    while not stop.is_set():
        try:
            data, addr = sock.recvfrom(4096)
        except socket.timeout:
            continue
        except OSError:
            break
        try:
            qname, qend = parse_dns_name(data, 12)
            qtype, _ = struct.unpack(">HH", data[qend:qend + 4])
        except Exception:
            continue
        log({"ev": "dns", "src": addr[0], "q": qname, "type": qtype})
        if qtype != 1:
            resp = data[:2] + struct.pack(">H", 0x8180) + b"\x00\x01\x00\x00\x00\x00\x00\x00" + data[12:qend + 4]
        else:
            rdata = socket.inet_aton(HOST_IP)
            resp = (data[:2] + struct.pack(">H", 0x8180)
                    + struct.pack(">HHHH", 1, 1, 0, 0)
                    + data[12:qend + 4]
                    + b"\xc0\x0c" + struct.pack(">HHIH", 1, 1, 30, len(rdata)) + rdata)
        try:
            sock.sendto(resp, addr)
        except OSError:
            pass
    sock.close()


class Handler(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"

    def _all(self):
        host = self.headers.get("Host", "-")
        ua = self.headers.get("User-Agent", "-")
        hdrs = {k: v for k, v in self.headers.items()}
        log({"ev": "http", "method": self.command, "path": self.path,
             "host": host, "ua": ua, "src": self.client_address[0], "headers": hdrs})
        path = self.path.split("?")[0]
        probe = ("hotspot-detect", "library/test/success", "success.txt", "ncsi.txt",
                 "connecttest", "generate_204", "canonical.html", "hotspot")
        if any(p in path for p in probe) or path == "/":
            loc = f"http://{HOST_IP}/{LANDING}?from={host}{path}"
            # Answer is deliberately NOT "Success": empty-or-HTML body plus a
            # 302 to the landing page we control (CNS treats the chain end as
            # the portal page).
            body = (b"<html><body>Not Success</body></html>"
                    if "hotspot-detect" in path else b"")
            self.send_response(302)
            self.send_header("Location", loc)
            self.send_header("Content-Type", "text/html; charset=utf-8")
            self.send_header("Content-Length", str(len(body)))
            self.end_headers()
            if self.command != "HEAD" and body:
                self.wfile.write(body)
            return
        if path == "/benign":
            body = BENIGN_HTML
        elif path == "/jscheck":
            body = JSCHECK_HTML
        elif path == "/portal":
            body = PORTAL_HTML
        else:
            body = None
        if body is not None:
            self.send_response(200)
            self.send_header("Content-Type", "text/html; charset=utf-8")
            self.send_header("Content-Length", str(len(body)))
            self.send_header("Cache-Control", "no-store")
            self.end_headers()
            if self.command != "HEAD":
                self.wfile.write(body)
            return
        body = b"ok"
        self.send_response(200)
        self.send_header("Content-Type", "text/plain")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        if self.command != "HEAD":
            self.wfile.write(body)

    def do_GET(self):
        self._all()

    def do_HEAD(self):
        self._all()

    def do_POST(self):
        self._all()

    def log_message(self, *args):
        pass


def main() -> int:
    global LOG_PATH, LANDING
    ap = argparse.ArgumentParser()
    ap.add_argument("--stamp", default=time.strftime("%Y%m%d-%H%M%S"))
    ap.add_argument("--landing", choices=("benign", "portal", "jscheck"),
                    default="benign")
    args = ap.parse_args()
    LANDING = args.landing
    (ROOT / "lab" / "logs").mkdir(parents=True, exist_ok=True)
    LOG_PATH = ROOT / "lab" / "logs" / f"portal-{args.stamp}.jsonl"
    stop = threading.Event()
    threading.Thread(target=dns_loop, args=(stop,), daemon=True).start()
    srv = ThreadingHTTPServer(("0.0.0.0", 80), Handler)
    threading.Thread(target=srv.serve_forever, daemon=True).start()
    log({"ev": "http_listen", "port": 80})
    try:
        while True:
            time.sleep(1)
    except KeyboardInterrupt:
        stop.set()
        srv.shutdown()
    return 0


if __name__ == "__main__":
    sys.exit(main())
