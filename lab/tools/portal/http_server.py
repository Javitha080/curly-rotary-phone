"""Captive-portal HTTP server for the Setup-Assistant WebSheet (Track 3).

Serves the detection endpoints that make iOS mark the network captive, the
delivery page that runs in the sheet's WebContent process, and the beacon /
capability endpoints that prove JS executed. Every request is appended to a
JSONL log with the §8 schema.

Design rules from the spec, enforced here:
  * the detect body must NOT contain the string "Success" (that reads as
    *not* captive and no sheet appears);
  * no ``Cache-Control`` header anywhere (let the client revalidate);
  * no CSP header anywhere (a CSP would block the beacon);
  * ``Connection: close`` on the probe paths so a hung socket can never
    stall detection;
  * unknown paths 302 -> ``/portal`` (but ``/portal`` itself never redirects).

    python lab/tools/portal/http_server.py --selftest   # start, hit, exit
"""
from __future__ import annotations

import argparse
import base64
import json
import pathlib
import sys
import time
import threading
from email.utils import formatdate
import urllib.parse
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import _common as C  # noqa: E402

# The canonical *positive* (non-captive) body is
#   <HTML><HEAD><TITLE>Success</TITLE></HEAD><BODY>Success</BODY></HTML>
# Any body without "Success" reads as captive. Keep this string free of it.
DETECT_BODY = b"<HTML><BODY>Captive</BODY></HTML>"

# 1x1 fully-transparent GIF, served for /beacon and /cap so the browser treats
# the beacon as an image load (more reliable than fetch() in a restricted
# WebView).
TRANSPARENT_GIF = base64.b64decode(
    "R0lGODlhAQABAIAAAAAAAP///yH5BAEAAAAALAAAAAABAAEAAAIBRAA7"
)

# Paths that exist purely to answer the OS probe. They always close.
PROBE_PATHS = {"/hotspot-detect.html", "/library/test/success.html", "/captive-portal"}

PAGES = pathlib.Path(__file__).resolve().parent / "pages"


def _gif_headers() -> list[tuple[str, str]]:
    # spec §12: NO Cache-Control on any response (this used to carry
    # "no-store, no-cache, must-revalidate" to stop a cached 1x1 swallowing
    # a beacon — wrong fix, and a spec violation: with no freshness info and
    # no validators WebKit's determineRevalidationPolicy computes
    # freshnessLifetime()==0 and canUseCacheValidator()==false -> Reload, so
    # every beacon re-requests anyway.  The pages additionally unique-URL
    # every beacon with &t= so a repeated URL can never be served from
    # cache.  Returns no headers; kept as a function so the call sites
    # document that beacon responses are deliberately bare.
    return []


class PortalHandler(BaseHTTPRequestHandler):
    server_version = "PortalHarness/1.0"
    protocol_version = "HTTP/1.1"

    # Injected by make_server().
    our_ip: str = "0.0.0.0"
    mode: str = "A"
    jsonl = None
    text = None
    _log_lock = threading.Lock()

    def setup(self) -> None:  # noqa: N802
        super().setup()
        # spec: no keep-alive beyond 5 s.  socketserver puts no timeout on
        # accepted connections (httpd.timeout does not propagate to them),
        # so an idle client would otherwise park this handler thread
        # forever.  The timeout applies per socket operation, so active
        # transfers — the 47 KB exploit page included — are unaffected.
        try:
            self.connection.settimeout(5.0)
        except OSError:
            pass

    def handle(self) -> None:  # noqa: N802
        try:
            super().handle()
        except OSError:
            # idle keep-alive expiry, or a peer that vanished mid-response:
            # close quietly instead of dumping a traceback per connection
            self.close_connection = True

    # ---------------------------------------------------------------- logging
    def _log(self, path: str, query: str, status: int, note: str = "") -> None:
        parsed = urllib.parse.parse_qs(query, keep_blank_values=True)

        def one(key: str) -> str:
            v = parsed.get(key)
            return (v[0] if v else "") or ""

        rec = {
            "ts": C.now_iso(),
            "src": self.client_address[0],
            "method": self.command,
            "path": path,
            "ua": self.headers.get("User-Agent", ""),
            "stage": one("stage"),
            "cve": one("cve") or None,
            "note": one("note") or note,
            "mode": self.mode,
            # raw query string carries the capability blob on /cap
            "query": query,
            "status": status,
        }
        with self._log_lock:
            if self.jsonl is not None:
                C.append_jsonl(self.jsonl, rec)
            if self.text is not None:
                self.text.write(
                    f"{rec['ts']} {rec['src']:<15} {rec['method']:<4} {path}"
                    f" -> {status} stage={rec['stage'] or '-'} cve={rec['cve'] or '-'}\n"
                )
                self.text.flush()
        print(
            f"[{rec['ts']}] {rec['src']:<15} {rec['method']:<4} {path}"
            f" -> {status} {('ua=' + rec['ua'][:60]) if rec['ua'] else ''}",
            flush=True,
        )

    # --------------------------------------------------------------- helpers
    def _respond(
        self,
        status: int,
        body: bytes,
        content_type: str,
        extra: list[tuple[str, str]] | None = None,
        note: str = "",
    ) -> None:
        parsed = urllib.parse.urlsplit(self.path)
        self.send_response(status)
        self.send_header("Content-Type", content_type)
        self.send_header("Content-Length", str(len(body)))
        # never emit Cache-Control or CSP; probe paths always close
        if parsed.path in PROBE_PATHS:
            self.send_header("Connection", "close")
            self.close_connection = True
        for k, v in (extra or []):
            self.send_header(k, v)
        self.end_headers()
        if self.command != "HEAD":
            self.wfile.write(body)
        self._log(parsed.path, parsed.query, status, note)

    def _redirect(self, location: str) -> None:
        parsed = urllib.parse.urlsplit(self.path)
        body = b""
        self.send_response(302)
        self.send_header("Location", location)
        self.send_header("Content-Length", "0")
        self.send_header("Connection", "close")
        self.close_connection = True
        self.end_headers()
        self._log(parsed.path, parsed.query, 302)

    def _serve_page(self, name: str, note: str = "") -> None:
        target = PAGES / name
        if not target.is_file():
            self._respond(
                404,
                f"missing page: pages/{name}\n".encode(),
                "text/plain; charset=utf-8",
                note=note,
            )
            return
        self._respond(
            200,
            target.read_bytes(),
            "text/html; charset=utf-8",
            note=note,
        )

    # -------------------------------------------------------------- routing
    def do_GET(self) -> None:  # noqa: N802
        self._route()

    def do_HEAD(self) -> None:  # noqa: N802
        self._route()

    def do_POST(self) -> None:  # noqa: N802
        # Drain the body so the socket stays sane, then treat like GET.
        # Bounded: the harness never receives a real POST body, and an
        # unbounded Content-Length would either pin this handler thread on
        # a slow client or allocate arbitrarily for a fast one.
        try:
            length = int(self.headers.get("Content-Length") or 0)
        except ValueError:
            length = -1
        if length < 0 or length > 65536:
            self.close_connection = True
            self._respond(413, b"payload too large\n", "text/plain",
                          note="post-refused")
            return
        if length:
            self.rfile.read(length)
        self._route()

    def _route(self) -> None:
        path = urllib.parse.urlsplit(self.path).path.rstrip("/") or "/"
        # keep the canonical trailing-free form for matching, but preserve
        # the exact detect paths (they have no trailing slash anyway)
        raw_path = urllib.parse.urlsplit(self.path).path

        if raw_path in ("/hotspot-detect.html", "/library/test/success.html"):
            ua = self.headers.get("User-Agent", "")
            # the CNS probe keeps getting the bare detect body; the CNA
            # WebSheet's own browser (mobile WebKit UA) is sent to /portal so
            # its JS can run (AT4/AT5). urllib/curl/desktop UAs stay on 200.
            if "AppleWebKit" in ua and ("Mobile" in ua or "iPhone" in ua):
                # absolute URL: the sheet must not need a DNS re-resolution
                # mid-redirect (its cached A for the probe host may be stale).
                # cb= busts WebKit's disk cache: responses carry no
                # Cache-Control (spec), so an identical URL after a reboot is
                # served from cache and the sheet never sees updated content.
                self._redirect(f"http://{self.our_ip}/portal?cb={int(time.time())}")
                return
            # 200 + body WITHOUT "Success" => captive. Connection: close.
            self._respond(200, DETECT_BODY, "text/html; charset=utf-8")
            return

        if raw_path == "/captive-portal":
            payload = json.dumps(
                {
                    "captive": True,
                    "user-portal-url": f"http://{self.our_ip}/portal?cb={int(time.time())}",
                }
            ).encode()
            self._respond(200, payload, "application/json")
            return

        if path == "/portal":
            # the delivery page itself must never redirect
            self._serve_page("portal.html")
            return

        if path == "/beacon":
            self._respond(200, TRANSPARENT_GIF, "image/gif", _gif_headers())
            return

        if path == "/cap":
            self._respond(200, TRANSPARENT_GIF, "image/gif", _gif_headers())
            return

        if path == "/trig.ttf":
            # AT7 run 7: HTTP-served webfont with response freshness.
            # Run 6 proved residency alone is insufficient: with no
            # Cache-Control, no Expires and no validators, WebKit's
            # determineRevalidationPolicy computes freshnessLifetime()==0
            # (CacheValidation.cpp), so isExpired()->YesDueToExpired and
            # canUseCacheValidator()==false => Reload: the second FontFace's
            # ctor-time requestFont issued GET #2, the source stayed Pending,
            # and the re-entry landed in rAF instead of the paint walk.
            # A far-future Expires (the spec bars Cache-Control/CSP only;
            # probe paths are untouched) makes the policy return Use, so the
            # complete cached CachedFont addClient()s synchronously ->
            # source Success inside the ctor -> window open.
            font = PAGES / "trig.ttf"
            if font.is_file():
                self._respond(
                    200,
                    font.read_bytes(),
                    "font/ttf",
                    extra=[("Expires", formatdate(time.time() + 365 * 86400, usegmt=True))],
                    note="font",
                )
            else:
                self._respond(404, b"missing trig.ttf\n", "text/plain")
            return

        if path == "/exploit":
            # C1 owns pages/exploit.html. Until C1 drops a payload we serve an
            # unmistakable empty-slot marker and never fabricate an exploit.
            if (PAGES / "exploit.html").is_file():
                self._serve_page("exploit.html", note="exploit-slot")
            else:
                self._respond(
                    200,
                    b"<!doctype html><meta charset=utf-8>"
                    b"<title>exploit slot empty</title>"
                    b"<h1>exploit slot empty</h1>"
                    b"<p>C1 has not dropped a payload into pages/exploit.html yet.</p>",
                    "text/html; charset=utf-8",
                    note="exploit-slot-empty",
                )
            return

        if path.startswith("/crash/"):
            name = path[len("/crash/"):]
            # only a bare filename may be served (no traversal)
            if "/" in name or "\\" in name or name.startswith("."):
                self._respond(400, b"bad crash name\n", "text/plain")
                return
            self._serve_page(f"crash-{name}.html", note="crash")
            return

        if path == "/":
            self._redirect(f"http://{self.our_ip}/portal?cb={int(time.time())}")
            return

        # anything else: 302 -> the delivery page (cb: cache-bust, see above)
        self._redirect(f"/portal?cb={int(time.time())}")

    def log_message(self, *args) -> None:  # silence the default stderr log
        pass


def make_server(
    our_ip: str,
    mode: str,
    host: str = "0.0.0.0",
    port: int = 80,
    jsonl_path: pathlib.Path | None = None,
    text_path: pathlib.Path | None = None,
) -> tuple[ThreadingHTTPServer, list]:
    jsonl_path = jsonl_path or C.log_file("portal", "jsonl")
    text_path = text_path or C.log_file("portal")
    jsonl_path.parent.mkdir(parents=True, exist_ok=True)
    jsonl = jsonl_path.open("a", encoding="utf-8")
    text = text_path.open("a", encoding="utf-8")

    handler = type(
        "BoundPortalHandler",
        (PortalHandler,),
        {
            "our_ip": our_ip,
            "mode": mode,
            "jsonl": jsonl,
            "text": text,
            "_log_lock": threading.Lock(),
        },
    )
    httpd = ThreadingHTTPServer((host, port), handler)
    httpd.timeout = 5  # no request may hold a socket longer than 5 s
    return httpd, [jsonl, text]


def selftest(port: int = 8080) -> int:
    import time
    import urllib.request

    httpd, handles = make_server("192.168.8.166", "A", host="127.0.0.1", port=port)
    t = threading.Thread(target=httpd.serve_forever, daemon=True)
    t.start()
    time.sleep(0.3)
    ok = True

    def hit(path: str) -> tuple[int, bytes, dict]:
        # do NOT follow redirects: the assertion needs to see the 302 itself
        class _NoRedirect(urllib.request.HTTPRedirectHandler):
            def redirect_request(self, req, fp, code, msg, headers, newurl):
                return None

        opener = urllib.request.build_opener(_NoRedirect)
        req = urllib.request.Request(f"http://127.0.0.1:{port}{path}")
        try:
            with opener.open(req, timeout=5) as r:
                return r.status, r.read(), dict(r.headers)
        except urllib.error.HTTPError as e:
            return e.code, e.read(), dict(e.headers)

    # AT1 mechanics: detect body resolves captive (no "Success")
    st, body, hdr = hit("/hotspot-detect.html")
    captive = st == 200 and b"Success" not in body
    print(f"[selftest] detect -> {st} body={body!r} captive={captive}")
    ok &= captive
    # probe paths must close (spec: a hung socket can never stall detection)
    conn = next((v for k, v in hdr.items() if k.lower() == "connection"), "")
    print(f"[selftest] detect Connection: {conn or '(missing)'}")
    ok &= conn.lower() == "close"
    # spec §12: no Cache-Control / CSP may appear on ANY response
    bad = [k for k in hdr
           if k.lower() in ("cache-control", "content-security-policy")]
    if bad:
        print(f"[selftest] FORBIDDEN response headers on detect: {bad}")
    ok &= not bad

    st, body, _ = hit("/library/test/success.html")
    print(f"[selftest] success.html -> {st} captive={b'Success' not in body}")
    ok &= st == 200 and b"Success" not in body

    st, body, _ = hit("/captive-portal")
    print(f"[selftest] captive-portal -> {st} {body.decode(errors='replace')}")
    ok &= st == 200 and b'"captive": true' in body

    st, body, hdr = hit("/beacon?stage=pre&cve=TEST")
    print(f"[selftest] beacon -> {st} len={len(body)} ct={hdr.get('Content-Type')}")
    ok &= st == 200 and body == TRANSPARENT_GIF
    # spec §12 on the beacon response too (this is where the old
    # Cache-Control violation lived)
    bad = [k for k in hdr
           if k.lower() in ("cache-control", "content-security-policy")]
    if bad:
        print(f"[selftest] FORBIDDEN response headers on /beacon: {bad}")
    ok &= not bad

    # /portal must serve, never redirect (spec: the delivery page itself
    # never redirects)
    st, body, _ = hit("/portal")
    print(f"[selftest] portal -> {st} len={len(body)} (expect 200, no redirect)")
    ok &= st == 200

    st, body, _ = hit("/no-such-path")
    print(f"[selftest] unknown -> {st} (expect 302)")
    ok &= st == 302

    st, body, _ = hit("/crash/does-not-exist")
    print(f"[selftest] crash missing -> {st} (expect 404)")
    ok &= st == 404

    time.sleep(0.2)
    httpd.shutdown()
    for h in handles:
        h.flush()
        h.close()
    print(f"[selftest] jsonl={C.LOGS}/portal-*.jsonl")
    print("[selftest]", "PASS" if ok else "FAIL")
    return 0 if ok else 1


def main() -> int:
    C.setup_console()
    ap = argparse.ArgumentParser(description="Captive-portal HTTP server")
    ap.add_argument("--host", default="0.0.0.0")
    ap.add_argument("--port", type=int, default=80)
    ap.add_argument("--our-ip", default=C.local_ipv4())
    ap.add_argument("--mode", default="A", choices=["A", "B"])
    ap.add_argument("--selftest", action="store_true")
    args = ap.parse_args()

    C.ensure_dirs()
    if args.selftest:
        return selftest()

    httpd, handles = make_server(args.our_ip, args.mode, args.host, args.port)
    print(f"[*] portal HTTP on {args.host}:{args.port}  our_ip={args.our_ip} mode={args.mode}")
    print("[*] detect:  GET /hotspot-detect.html  -> 200, no 'Success'")
    print("[*] portal:  GET /portal               -> delivery page")
    print("[*] beacons: GET /beacon, /cap         -> 1x1 gif, logged")
    try:
        httpd.serve_forever(poll_interval=0.5)
    except KeyboardInterrupt:
        print("\n[*] stopped")
    finally:
        httpd.server_close()
        for h in handles:
            h.flush()
            h.close()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
