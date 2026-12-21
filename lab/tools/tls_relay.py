"""SNI-aware TCP relay on :443 for the activation lab.

The iPhone's DNS points every A record at 192.168.8.166.  Without a listener
on 443 every TLS flow dies in SYN_SENT (Setup/MAD blackhole).  This relay
peeks the ClientHello, logs the SNI, then splices the raw stream to the real
host, so TLS stays end-to-end and Apple sees the real client.

Usage: python lab/tools/tls_relay.py [--port 443] [--default-host HOST]
"""
from __future__ import annotations

import argparse
import asyncio
import json
import socket
import struct
import sys
import time
from pathlib import Path

LOGDIR = Path("lab/logs")
LOGDIR.mkdir(parents=True, exist_ok=True)
LOG = (LOGDIR / "tls_relay.jsonl").open("a", encoding="utf-8", buffering=1)


def log(ev: dict) -> None:
    ev["t"] = round(time.time(), 3)
    LOG.write(json.dumps(ev, separators=(",", ":")) + "\n")


def parse_sni(buf: bytes):
    """Return (sni, need_more). sni=None means no SNI / not TLS."""
    if len(buf) < 5:
        return None, True
    if buf[0] != 0x16:  # not a TLS handshake record
        return None, False
    rec_len = struct.unpack(">H", buf[3:5])[0]
    if len(buf) < 5 + rec_len:
        return None, True
    p = 5
    if len(buf) < p + 4 or buf[p] != 0x01:  # not ClientHello
        return None, False
    hsl = int.from_bytes(buf[p + 1:p + 4], "big")
    end = min(len(buf), p + 4 + hsl)
    q = p + 4
    if q + 2 + 32 > end:
        return None, False
    q += 2 + 32
    sid_len = buf[q]
    q += 1 + sid_len
    if q + 2 > end:
        return None, False
    cs_len = struct.unpack(">H", buf[q:q + 2])[0]
    q += 2 + cs_len
    if q + 1 > end:
        return None, False
    comp_len = buf[q]
    q += 1 + comp_len
    if q + 2 > end:
        return None, False
    ext_len = struct.unpack(">H", buf[q:q + 2])[0]
    q += 2
    ext_end = min(end, q + ext_len)
    while q + 4 <= ext_end:
        et, el = struct.unpack(">HH", buf[q:q + 4])
        q += 4
        if et == 0 and q + el <= ext_end:
            data = buf[q:q + el]
            if len(data) >= 2:
                list_len = struct.unpack(">H", data[:2])[0]
                r = 2
                while r + 3 <= min(len(data), 2 + list_len):
                    nt = data[r]
                    nl = struct.unpack(">H", data[r + 1:r + 3])[0]
                    r += 3
                    if nt == 0:
                        return data[r:r + nl].decode("ascii", "ignore"), False
                    r += nl
        q += el
    return None, False


async def pump(r: asyncio.StreamReader, w: asyncio.StreamWriter, counter: list) -> None:
    try:
        while True:
            b = await r.read(65536)
            if not b:
                break
            counter[0] += len(b)
            w.write(b)
            await w.drain()
    except (ConnectionError, asyncio.IncompleteReadError, OSError):
        pass
    finally:
        try:
            w.close()
        except Exception:
            pass


async def handle(reader: asyncio.StreamReader, writer: asyncio.StreamWriter,
                 default_host: str | None) -> None:
    peer = writer.get_extra_info("peername")
    src = f"{peer[0]}:{peer[1]}" if peer else "?"
    buf = b""
    sni = None
    try:
        while len(buf) < 65536:
            chunk = await asyncio.wait_for(reader.read(4096), timeout=5)
            if not chunk:
                break
            buf += chunk
            sni, need_more = parse_sni(buf)
            if not need_more:
                break
    except (asyncio.TimeoutError, ConnectionError, OSError):
        pass
    host = sni or default_host
    if not host:
        log({"ev": "no_sni", "src": src, "head": buf[:24].hex()})
        writer.close()
        return
    try:
        up_r, up_w = await asyncio.wait_for(
            asyncio.open_connection(host, 443, family=socket.AF_INET), timeout=10)
    except Exception as e:
        log({"ev": "upstream_fail", "src": src, "sni": sni, "err": f"{type(e).__name__}: {e}"})
        writer.close()
        return
    upeer = up_w.get_extra_info("peername")
    log({"ev": "connect", "src": src, "sni": sni, "up": f"{upeer[0]}:{upeer[1]}" if upeer else "?"})
    c2s, s2c = [len(buf)], [0]
    t0 = time.time()
    if buf:
        up_w.write(buf)
        await up_w.drain()
    await asyncio.gather(pump(reader, up_w, c2s), pump(up_r, writer, s2c))
    log({"ev": "close", "src": src, "sni": sni, "c2s": c2s[0], "s2c": s2c[0],
         "dur": round(time.time() - t0, 2)})


async def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--port", type=int, default=443)
    ap.add_argument("--default-host", default=None)
    args = ap.parse_args()
    srv = await asyncio.start_server(
        lambda r, w: handle(r, w, args.default_host), "0.0.0.0", args.port)
    log({"ev": "listen", "port": args.port, "default_host": args.default_host})
    print(f"relay listening on 0.0.0.0:{args.port}", flush=True)
    async with srv:
        await srv.serve_forever()


if __name__ == "__main__":
    try:
        asyncio.run(main())
    except KeyboardInterrupt:
        pass
