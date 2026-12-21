#!/usr/bin/env python3
"""Captive-portal responder kit for iOS Activation Lock research (no Wi-Fi adapter needed).

DNS (UDP): answers every A query with --answer (default: this host), so the phone's
captive-portal probe names (captive.apple.com, www.apple.com, ...) resolve here.
HTTP (TCP): serves the iOS captive-success page and logs every request.

Transports for the phone's traffic (host has Ethernet only):
  * router with custom DNS -> this machine's LAN IP
  * Android hotspot with manual DNS -> this machine's LAN IP

Usage:
  python captive_portal_kit.py --selftest                # step 1: local loopback verify
  python captive_portal_kit.py --answer 192.168.1.50     # step 2: run for real on LAN
"""
import argparse
import socket
import struct
import sys
import threading
import time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

LOG_LOCK = threading.Lock()


def log(msg):
    line = f"{time.strftime('%Y-%m-%d %H:%M:%S')} {msg}"
    with LOG_LOCK:
        print(line, flush=True)


# --------------------------------------------------------------------------- DNS

def parse_dns_name(data, offset):
    labels = []
    jumped = False
    orig = offset
    while True:
        if offset >= len(data):
            raise ValueError("name overrun")
        length = data[offset]
        if length == 0:
            offset += 1
            break
        if length & 0xC0 == 0xC0:
            if offset + 1 >= len(data):
                raise ValueError("bad pointer")
            ptr = ((length & 0x3F) << 8) | data[offset + 1]
            if not jumped:
                orig = offset + 2
                jumped = True
            offset = ptr
            continue
        offset += 1
        labels.append(data[offset:offset + length].decode("latin-1"))
        offset += length
    return ".".join(labels), (orig if jumped else offset)


def build_dns_response(query, answer_ip):
    if len(query) < 12:
        return None
    tid = query[:2]
    flags = struct.pack(">H", 0x8180)  # QR|RD|RA, NOERROR
    try:
        qname, qend = parse_dns_name(query, 12)
        qtype, qclass = struct.unpack(">HH", query[qend:qend + 4])
        question = query[12:qend + 4]
    except (ValueError, struct.error):
        return None
    log(f"DNS query from client: {qname} type={qtype}")
    if qtype == 1:  # A
        rdata = socket.inet_aton(answer_ip)
        answer = (b"\xc0\x0c" + struct.pack(">HHIH", 1, 1, 60, len(rdata)) + rdata)
        ancount = 1
    else:
        # AAAA/other: NOERROR with no answer -> client falls back to A
        answer = b""
        ancount = 0
    header = tid + flags + struct.pack(">HHHH", 1, ancount, 0, 0)
    return header + question + answer


def dns_server(serve_ip, port, answer_ip, stop_evt):
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    try:
        sock.bind((serve_ip, port))
    except PermissionError:
        log(f"DNS bind {serve_ip}:{port} denied (run elevated, or use --dns-port 5353 "
            f"and point the router's custom DNS at this host's IP:53 instead)")
        return
    sock.settimeout(1.0)
    log(f"DNS listening on {serve_ip}:{port}, A answers -> {answer_ip}")
    while not stop_evt.is_set():
        try:
            data, addr = sock.recvfrom(4096)
        except socket.timeout:
            continue
        except OSError:
            break
        resp = build_dns_response(data, answer_ip)
        if resp:
            try:
                sock.sendto(resp, addr)
            except OSError:
                pass
    sock.close()


# --------------------------------------------------------------------------- HTTP

SUCCESS_BODY = b"Success"
IOS_CAPTIVE_PATHS = {
    "/hotspot-detect.html",
    "/library/test/success.html",
    "/success.txt",
    "/ncsi.txt",
    "/connecttest.txt",
    "/generate_204",
    "/canonical.html",
}


class CaptiveHandler(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"
    server_version = "CaptivePortalKit/1.0"
    answer_ip = "127.0.0.1"

    def _handle(self):
        ua = self.headers.get("User-Agent", "-")
        host = self.headers.get("Host", "-")
        log(f"HTTP {self.command} {self.path} host={host} ua={ua} from {self.client_address[0]}")
        body = SUCCESS_BODY if self.path.split("?")[0] in IOS_CAPTIVE_PATHS else b"OK"
        ctype = "text/html" if body == SUCCESS_BODY else "text/plain"
        self.send_response(200)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        try:
            if self.command != "HEAD":
                self.wfile.write(body)
        except (BrokenPipeError, ConnectionResetError):
            pass

    def do_GET(self):
        self._handle()

    def do_HEAD(self):
        self._handle()

    def log_message(self, *args):
        pass  # we log ourselves


def http_server(serve_ip, port, stop_evt):
    srv = ThreadingHTTPServer((serve_ip, port), CaptiveHandler)
    log(f"HTTP listening on {serve_ip}:{port}")
    t = threading.Thread(target=srv.serve_forever, daemon=True)
    t.start()
    while not stop_evt.is_set():
        time.sleep(0.2)
    srv.shutdown()


# ------------------------------------------------------------------------ selftest

def selftest():
    """Step 1 verification: loopback DNS + HTTP round-trips, no device involved."""
    stop = threading.Event()
    dns_port, http_port = 15353, 18080
    answer = "127.0.0.1"
    threading.Thread(target=dns_server, args=("127.0.0.1", dns_port, answer, stop), daemon=True).start()
    threading.Thread(target=http_server, args=("127.0.0.1", http_port, stop), daemon=True).start()
    time.sleep(0.5)
    failures = []

    # DNS A query for captive.apple.com
    q = struct.pack(">HHHHHH", 0x1234, 0x0100, 1, 0, 0, 0)
    for lbl in b"captive.apple.com".split(b"."):
        q += bytes([len(lbl)]) + lbl
    q += b"\x00" + struct.pack(">HH", 1, 1)
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    s.settimeout(3)
    try:
        s.sendto(q, ("127.0.0.1", dns_port))
        resp, _ = s.recvfrom(512)
        ip = socket.inet_ntoa(resp[-4:]) if len(resp) >= 4 else "?"
        ok = resp[2:4] == b"\x81\x80" and ip == answer
        log(f"DNS selftest: answer={ip} expected={answer} -> {'PASS' if ok else 'FAIL'}")
        if not ok:
            failures.append("dns")
    except Exception as e:
        log(f"DNS selftest: FAIL ({e})")
        failures.append("dns")
    finally:
        s.close()

    # HTTP GET of the iOS captive probe path (read to completion via Content-Length)
    try:
        c = socket.create_connection(("127.0.0.1", http_port), timeout=3)
        c.sendall(b"GET /hotspot-detect.html HTTP/1.1\r\nHost: captive.apple.com\r\n"
                  b"Connection: close\r\n\r\n")
        data = b""
        while True:
            chunk = c.recv(4096)
            if not chunk:
                break
            data += chunk
            if b"\r\n\r\n" in data:
                head, _, body = data.partition(b"\r\n\r\n")
                clen = 0
                for line in head.split(b"\r\n"):
                    if line.lower().startswith(b"content-length:"):
                        clen = int(line.split(b":")[1].strip())
                if len(body) >= clen:
                    break
        c.close()
        head, _, body = data.partition(b"\r\n\r\n")
        ok = head.startswith(b"HTTP/1.1 200") and body[:7] == b"Success"
        log(f"HTTP selftest: {'PASS' if ok else 'FAIL'} head={head[:30]!r} body={body!r}")
        if not ok:
            failures.append("http")
    except Exception as e:
        log(f"HTTP selftest: FAIL ({e})")
        failures.append("http")

    stop.set()
    if failures:
        print(f"SELFTEST FAILED: {failures}")
        return 1
    print("SELFTEST PASSED (DNS + HTTP)")
    return 0


# --------------------------------------------------------------------------- main

def detect_lan_ip():
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    try:
        s.connect(("172.217.1.1", 80))  # no packets actually sent
        return s.getsockname()[0]
    except OSError:
        return "0.0.0.0"
    finally:
        s.close()


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--selftest", action="store_true", help="local loopback verification only")
    ap.add_argument("--answer", default=None, help="IP to return for all A queries (default: LAN IP)")
    ap.add_argument("--serve-ip", default="0.0.0.0", help="local address to bind")
    ap.add_argument("--dns-port", type=int, default=53)
    ap.add_argument("--http-port", type=int, default=80)
    args = ap.parse_args()

    if args.selftest:
        sys.exit(selftest())

    answer = args.answer or detect_lan_ip()
    stop = threading.Event()
    threading.Thread(target=dns_server, args=(args.serve_ip, args.dns_port, answer, stop), daemon=True).start()
    threading.Thread(target=http_server, args=(args.serve_ip, args.http_port, stop), daemon=True).start()
    log(f"kit running: point phone DNS at this host ({answer}), Ctrl+C to stop")
    try:
        while True:
            time.sleep(1)
    except KeyboardInterrupt:
        stop.set()
        log("stopped")


if __name__ == "__main__":
    main()
