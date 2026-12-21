#!/usr/bin/env python3
"""HTTP/HTTPS forward proxy for the lab LAN (own devices only).

Point the iPhone's Wi-Fi proxy at this host and every request it makes
lands in the log, independent of DNS behaviour:

  - absolute-URI GET/POST (Safari, apps, and the captive probe if it
    honours the system proxy)  -> logged, probe paths answered locally
    with a 302 to the portal, everything else forwarded to the internet
    so the phone keeps working;
  - CONNECT tunnels (HTTPS)    -> target host:port logged, bytes relayed
    untouched (no MITM, no cert installed);
  - origin-form requests       -> forwarded via the Host header.

Evidence: lab/logs/proxy-<stamp>.jsonl

Usage:
  python lab/tools/http_proxy.py --stamp <stamp> [--port 8080]
"""
from __future__ import annotations

import argparse
import json
import pathlib
import socket
import socketserver
import struct
import sys
import threading
import time

ROOT = pathlib.Path(__file__).resolve().parents[2]
HOST_IP = "192.168.8.166"
MAX_HEAD = 65536
UPSTREAMS = ["8.8.8.8", "1.1.1.1"]  # fallback resolvers python can reach
PROBE_PATHS = (
    "hotspot-detect", "library/test/success", "success.txt", "ncsi.txt",
    "connecttest", "generate_204", "canonical.html", "connecttest.txt",
)
LOG_LOCK = threading.Lock()
LOG_PATH: pathlib.Path | None = None


def log(obj: dict) -> None:
    obj = {"t": round(time.time(), 3), **obj}
    line = json.dumps(obj, ensure_ascii=False)
    with LOG_LOCK:
        print(line, flush=True)
        if LOG_PATH is not None:
            with LOG_PATH.open("a", encoding="utf-8") as fh:
                fh.write(line + "\n")


# ------------------------------------------------------------------ resolver

def _skip_name(data: bytes, off: int) -> int:
    while off < len(data):
        length = data[off]
        if length == 0:
            return off + 1
        if length & 0xC0 == 0xC0:
            return off + 2
        off += 1 + length
    raise ValueError("overrun")


def _raw_a(host: str) -> str | None:
    """A-record lookup via a public resolver (python can reach these even
    though the sandbox blocks loopback/LAN :53)."""
    tid = int.from_bytes(host.encode()[:2].ljust(2, b"\x00"), "big") ^ int(time.time()) & 0xFFFF
    q = struct.pack(">HHHHHH", tid, 0x0100, 1, 0, 0, 0)
    for label in host.split("."):
        q += bytes([len(label)]) + label.encode("latin-1")
    q += b"\x00\x00\x01\x00\x01"
    for up in UPSTREAMS:
        s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        s.settimeout(2.5)
        try:
            s.sendto(q, (up, 53))
            data, _ = s.recvfrom(512)
        except OSError:
            continue
        finally:
            s.close()
        try:
            if data[:2] != struct.pack(">H", tid) or len(data) < 12:
                continue
            ancount = struct.unpack(">H", data[6:8])[0]
            off = _skip_name(data, 12) + 4  # skip question
            for _ in range(ancount):
                off = _skip_name(data, off)
                rtype, rclass, ttl, rdlen = struct.unpack(">HHIH", data[off:off + 10])
                off += 10
                rdata = data[off:off + rdlen]
                off += rdlen
                if rtype == 1 and rdlen == 4:
                    return socket.inet_ntoa(rdata)
        except (ValueError, struct.error, IndexError):
            continue
    return None


def resolve(host: str) -> str | None:
    if host == HOST_IP:
        return HOST_IP
    try:
        return socket.getaddrinfo(host, None, socket.AF_INET, socket.SOCK_STREAM)[0][4][0]
    except OSError:
        return _raw_a(host)


# ------------------------------------------------------------------ plumbing

def recv_head(sock: socket.socket) -> bytes | None:
    buf = b""
    while b"\r\n\r\n" not in buf:
        chunk = sock.recv(4096)
        if not chunk:
            return None
        buf += chunk
        if len(buf) > MAX_HEAD:
            return None
    return buf


def pump(src: socket.socket, dst: socket.socket, counter: list) -> None:
    try:
        while True:
            data = src.recv(65536)
            if not data:
                break
            counter[0] += len(data)
            dst.sendall(data)
    except OSError:
        pass
    finally:
        try:
            dst.shutdown(socket.SHUT_WR)
        except OSError:
            pass


def tunnel(client: socket.socket, upstream: socket.socket, rest: bytes, target: str) -> None:
    counters = [len(rest), 0]
    if rest:
        try:
            upstream.sendall(rest)
        except OSError:
            pass
    t1 = threading.Thread(target=pump, args=(client, upstream, counters), daemon=True)
    t2 = threading.Thread(target=pump, args=(upstream, client, counters), daemon=True)
    t1.start()
    t2.start()
    t1.join()
    t2.join()
    log({"ev": "tunnel_close", "target": target,
         "c2s": counters[0], "s2c": counters[1]})


def send_status(client: socket.socket, code: int, extra: str = "") -> None:
    reason = {200: "OK", 302: "Found", 502: "Bad Gateway", 504: "Gateway Timeout"}.get(code, "X")
    msg = (f"HTTP/1.1 {code} {reason}\r\nConnection: close\r\nContent-Length: 0\r\n"
           f"{extra}\r\n").encode("latin-1")
    try:
        client.sendall(msg)
    except OSError:
        pass


def forward_http(client: socket.socket, method: str, target: str, ver: str,
                 headers: dict, body: bytes, src: str) -> None:
    """Relay a plain-http proxy request to the real origin."""
    if target.startswith("http://"):
        rest = target[7:]
        port = 80
        if ":" in rest.split("/")[0]:
            hostpart, _, portpart = rest.partition(":")
            host = hostpart
            pathport = portpart.split("/", 1)
            try:
                port = int(pathport[0])
            except ValueError:
                return
            path = "/" + pathport[1] if len(pathport) > 1 else "/"
        else:
            host = rest.split("/", 1)[0]
            path = "/" + rest.split("/", 1)[1] if "/" in rest else "/"
    else:  # origin-form: Host header carries the authority
        host = headers.get("Host", "").split(":")[0]
        port = 80
        if ":" in headers.get("Host", ""):
            try:
                port = int(headers["Host"].rsplit(":", 1)[1])
            except ValueError:
                port = 80
        path = target
    if not host:
        send_status(client, 400)
        return

    ip = resolve(host)
    if ip is None:
        log({"ev": "fwd_err", "src": src, "host": host, "why": "resolve"})
        send_status(client, 502)
        return
    try:
        upstream = socket.create_connection((ip, port), timeout=10)
    except OSError as e:
        log({"ev": "fwd_err", "src": src, "host": host, "why": f"connect:{e}"})
        send_status(client, 502)
        return
    upstream.settimeout(30)
    try:
        lines = [f"{method} {path} {ver}".encode("latin-1")]
        for k, v in headers.items():
            if k.lower() in ("proxy-connection", "connection"):
                continue
            lines.append(f"{k}: {v}".encode("latin-1"))
        lines.append(b"Connection: close")
        upstream.sendall(b"\r\n".join(lines) + b"\r\n\r\n" + body)
        sent = len(body)
        got = 0
        while True:
            data = upstream.recv(65536)
            if not data:
                break
            got += len(data)
            client.sendall(data)
        log({"ev": "fwd", "src": src, "method": method, "host": host, "path": path,
             "req_bytes": sent, "resp_bytes": got})
    except OSError as e:
        log({"ev": "fwd_err", "src": src, "host": host, "why": f"relay:{e}"})
    finally:
        try:
            upstream.close()
        except OSError:
            pass


# ------------------------------------------------------------------- handler

class ProxyHandler(socketserver.BaseRequestHandler):
    def handle(self) -> None:
        client = self.request
        src = self.client_address[0]
        client.settimeout(60)
        try:
            buf = recv_head(client)
            if not buf:
                return
            head, rest = buf.split(b"\r\n\r\n", 1)
            parts = head.split(b"\r\n", 1)[0].split(b" ")
            if len(parts) < 3:
                return
            method = parts[0].decode("latin-1")
            target = parts[1].decode("latin-1")
            ver = parts[2].decode("latin-1")
            headers: dict[str, str] = {}
            for ln in head.split(b"\r\n")[1:]:
                if b":" in ln:
                    k, v = ln.split(b":", 1)
                    headers[k.decode("latin-1").strip()] = v.decode("latin-1").strip()

            if method == "CONNECT":
                authority = target
                host, _, port_s = authority.partition(":")
                log({"ev": "connect", "src": src, "target": authority,
                     "ua": headers.get("User-Agent", "-")})
                ip = resolve(host)
                if ip is None:
                    send_status(client, 502)
                    return
                try:
                    upstream = socket.create_connection((ip, int(port_s or "443")), timeout=10)
                except OSError as e:
                    log({"ev": "connect_err", "src": src, "target": authority, "why": str(e)})
                    send_status(client, 502)
                    return
                upstream.settimeout(None)
                client.settimeout(None)
                send_status(client, 200)
                tunnel(client, upstream, rest, authority)
                try:
                    upstream.close()
                except OSError:
                    pass
                return

            # absolute-URI or origin-form
            cl = int(headers.get("Content-Length", "0") or 0)
            while len(rest) < cl:
                chunk = client.recv(4096)
                if not chunk:
                    break
                rest += chunk
            body = rest[:cl]
            extra = rest[cl:]

            host_hdr = headers.get("Host", "-")
            path = target
            if target.startswith("http://"):
                no_scheme = target[7:]
                path = "/" + no_scheme.split("/", 1)[1] if "/" in no_scheme else "/"
            log({"ev": "http", "src": src, "method": method, "url": target,
                 "host": host_hdr, "ua": headers.get("User-Agent", "-"),
                 "body_len": len(body),
                 "headers": {k: v for k, v in headers.items()}})

            probe = any(p in path for p in PROBE_PATHS)
            if probe:
                loc = f"http://{HOST_IP}/portal?from={host_hdr}{path}"
                send_status(client, 302, extra=f"Location: {loc}\r\n")
                log({"ev": "probe_hit", "src": src, "host": host_hdr, "path": path,
                     "ua": headers.get("User-Agent", "-")})
                return

            forward_http(client, method, target, ver, headers, body, src)
            if extra:
                pass  # pipelined bytes after a proxied request are dropped by design
        except (OSError, ValueError) as e:
            log({"ev": "handler_err", "src": src, "err": f"{type(e).__name__}: {e}"})
        finally:
            try:
                client.close()
            except OSError:
                pass


class ProxyServer(socketserver.ThreadingTCPServer):
    allow_reuse_address = True
    daemon_threads = True


def main() -> int:
    global LOG_PATH
    ap = argparse.ArgumentParser()
    ap.add_argument("--stamp", default=time.strftime("%Y%m%d-%H%M%S"))
    ap.add_argument("--port", type=int, default=8080)
    args = ap.parse_args()
    (ROOT / "lab" / "logs").mkdir(parents=True, exist_ok=True)
    LOG_PATH = ROOT / "lab" / "logs" / f"proxy-{args.stamp}.jsonl"
    srv = ProxyServer(("0.0.0.0", args.port), ProxyHandler)
    log({"ev": "listen", "port": args.port, "host": HOST_IP})
    try:
        srv.serve_forever()
    except KeyboardInterrupt:
        pass
    return 0


if __name__ == "__main__":
    sys.exit(main())
