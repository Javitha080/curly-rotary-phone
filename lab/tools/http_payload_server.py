"""Logging HTTP server for payload delivery experiments.

Serves files from lab/payloads and records every request (headers, body, hash)
to a JSONL log plus a human-readable log. Works as the stage-2/stage-1 host for
ApplePie/R1nderPest-style payload chains that point at this PC instead of a VPS.

    python lab/tools/http_payload_server.py --port 8001
    python lab/tools/http_payload_server.py --selftest   # start, self-request, exit

Endpoints: /__ping returns JSON; everything else is served from the payload dir.
"""
from __future__ import annotations

import argparse
import json
import pathlib
import socket
import sys
import threading
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

try:
    from flask import Flask, Response, jsonify, request, send_from_directory
except ImportError:
    print("Flask is required: python -m pip install flask")
    raise SystemExit(2)


def make_app(payload_dir: pathlib.Path, jsonl_path: pathlib.Path, text_path: pathlib.Path):
    app = Flask(__name__, static_folder=None)
    jsonl_path.parent.mkdir(parents=True, exist_ok=True)
    lock = threading.Lock()
    jsonl = jsonl_path.open("a", encoding="utf-8")
    text = text_path.open("a", encoding="utf-8")

    def record(entry: dict) -> None:
        with lock:
            C.append_jsonl(jsonl, entry)
            ua = entry.get("user_agent", "-")
            text.write(
                f"{entry['ts']} {entry['remote']} {entry['method']} {entry['path']}"
                f" body={entry['body_len']}B ua={ua}\n"
            )
            text.flush()
        print(
            f"[{entry['ts']}] {entry['remote']:<15} {entry['method']:<4} {entry['path']}"
            f" body={entry['body_len']}B ua={entry.get('user_agent','-')[:80]}",
            flush=True,
        )

    @app.before_request
    def _log_request():
        body = request.get_data(cache=True)
        entry = {
            "ts": C.now_iso(),
            "remote": request.remote_addr,
            "method": request.method,
            "path": request.path,
            "query": request.query_string.decode("utf-8", "replace"),
            "user_agent": request.headers.get("User-Agent", "-"),
            "headers": dict(request.headers),
            "body_len": len(body),
            "body_sha256": C.sha256(body) if body else "",
            "body_preview": body[:512].decode("utf-8", "replace"),
        }
        request.environ["lab_entry"] = entry
        record(entry)

    @app.after_request
    def _log_response(resp):
        entry = request.environ.get("lab_entry")
        if entry is not None:
            with lock:
                text.write(
                    f"    -> {resp.status_code} {resp.content_length if resp.content_length is not None else '-'}B\n"
                )
                text.flush()
        return resp

    @app.route("/__ping")
    def ping():
        return jsonify(
            host=socket.gethostname(),
            time=C.now_iso(),
            payload_dir=str(payload_dir),
            files=sorted(p.name for p in payload_dir.glob("*") if p.is_file()),
        )

    @app.route("/", defaults={"path": ""}, methods=["GET", "POST", "PUT", "HEAD", "OPTIONS"])
    @app.route("/<path:path>", methods=["GET", "POST", "PUT", "HEAD", "OPTIONS"])
    def serve(path: str):
        if not path:
            return Response("lab payload server\n", mimetype="text/plain")
        target = payload_dir / path
        if target.is_dir():
            return Response("directory request\n", status=404, mimetype="text/plain")
        if not target.exists():
            return Response("not found\n", status=404, mimetype="text/plain")
        return send_from_directory(payload_dir, path, conditional=True)

    return app, (jsonl, text)


def lan_urls(port: int) -> list[str]:
    ips = {C.local_ipv4()}
    try:
        for info in socket.getaddrinfo(socket.gethostname(), None, socket.AF_INET):
            ips.add(info[4][0])
    except OSError:
        pass
    return [f"http://{ip}:{port}/" for ip in sorted(ips)]


def selftest(port: int, payload_dir: pathlib.Path) -> int:
    import urllib.request

    app, handles = make_app(payload_dir, C.log_file("http", "jsonl"), C.log_file("http"))
    server = threading.Thread(
        target=lambda: app.run(host="127.0.0.1", port=port, threaded=True, use_reloader=False),
        daemon=True,
    )
    server.start()
    time.sleep(1.2)
    with urllib.request.urlopen(f"http://127.0.0.1:{port}/__ping", timeout=5) as r:
        print("[selftest] /__ping ->", r.status, r.read().decode()[:200])
    try:
        urllib.request.urlopen(f"http://127.0.0.1:{port}/does-not-exist", timeout=5)
    except Exception as exc:  # noqa: BLE001
        print("[selftest] 404 path ->", type(exc).__name__)
    time.sleep(0.4)
    for h in handles:
        h.flush()
    print("[selftest] logs:")
    for name in ("http",):
        for p in sorted(C.LOGS.glob(f"{name}-*")):
            print(f"  {p}  ({p.stat().st_size} B)")
    return 0


def main() -> int:
    C.setup_console()
    ap = argparse.ArgumentParser(description="Logging payload HTTP server")
    ap.add_argument("--host", default="0.0.0.0")
    ap.add_argument("--port", type=int, default=8001)
    ap.add_argument("--dir", default=str(C.PAYLOADS))
    ap.add_argument("--selftest", action="store_true")
    args = ap.parse_args()

    C.ensure_dirs()
    payload_dir = pathlib.Path(args.dir)
    payload_dir.mkdir(parents=True, exist_ok=True)

    if args.selftest:
        return selftest(args.port, payload_dir)

    app, _handles = make_app(payload_dir, C.log_file("http", "jsonl"), C.log_file("http"))
    print(f"[*] payload dir: {payload_dir}")
    print(f"[*] serving on {args.host}:{args.port}")
    for url in lan_urls(args.port):
        print(f"    {url}")
    print("[*] every request is logged to lab/logs/http-*.jsonl")
    app.run(host=args.host, port=args.port, threaded=True, use_reloader=False)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
