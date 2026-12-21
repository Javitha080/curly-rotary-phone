#!/usr/bin/env python3
"""Ranged IPSW extraction -- no full download.

IPSWs are ZIP archives; Apple's CDN honors HTTP Range. This pulls only:
  1. the ZIP tail (64 KiB)            -> EOCD / ZIP64 locator
  2. the central directory (one GET)  -> full entry index
  3. a single entry's local header + compressed bytes (one GET per extract)

Commands:
  ipsw_range.py index  <url>                 build + cache the entry index
  ipsw_range.py list   <url|-> [-g GLOB]     list entries (cached after index)
  ipsw_range.py info   <url|-> <entry>       show one entry's metadata
  ipsw_range.py extract <url|-> <entry> [-o OUT] [--verify]

<url|-> = the IPSW URL, or '-' to use the cached index from the last index run.

ZIP64 handled (iOS IPSWs exceed 4 GiB). CRC32 verified on extract.
Only ever downloads: 64 KiB tail + central directory + requested entries.
"""
from __future__ import annotations

import argparse
import binascii
import json
import pathlib
import re
import struct
import sys
import zlib

import requests

CACHE = pathlib.Path(__file__).resolve().parents[1] / "pulled" / "ipsw-index"
CHUNK = 1 << 20

EOCD_SIG = b"PK\x05\x06"
EOCD64_SIG = b"PK\x06\x06"
LOC64_SIG = b"PK\x06\x07"
CD_SIG = b"PK\x01\x02"
LH_SIG = b"PK\x03\x04"


def head_total(s: requests.Session, url: str) -> int:
    r = s.head(url, allow_redirects=True, timeout=60)
    r.raise_for_status()
    n = int(r.headers["Content-Length"])
    if r.headers.get("Accept-Ranges", "").lower() != "bytes":
        # some CDNs omit it on HEAD; a probe confirms
        p = s.get(url, headers={"Range": "bytes=0-0"}, timeout=60)
        if p.status_code != 206:
            raise SystemExit(f"server does not honor Range (got {p.status_code})")
        n = int(p.headers["Content-Range"].split("/")[-1])
    return n


def range_get(s: requests.Session, url: str, start: int, end: int) -> bytes:
    """Inclusive byte range [start, end]."""
    r = s.get(url, headers={"Range": f"bytes={start}-{end}"}, timeout=120)
    if r.status_code != 206:
        raise SystemExit(f"range GET {start}-{end} -> {r.status_code} (no 206)")
    return r.content


def find_eocd(tail: bytes, total: int) -> tuple[int, int, int, int]:
    """Return (cd_offset, cd_size, entries, zip64) from the archive tail."""
    i = tail.rfind(EOCD_SIG)
    if i < 0:
        raise SystemExit("EOCD not found in tail")
    _, _, _, n_disk, n_total, cd_size, cd_off, _ = struct.unpack_from(
        "<IHHHHIIH", tail, i)
    zip64 = False
    if cd_off == 0xFFFFFFFF or cd_size == 0xFFFFFFFF or n_total == 0xFFFF:
        # ZIP64 locator sits immediately before the EOCD
        j = tail.rfind(LOC64_SIG, 0, i)
        if j < 0:
            raise SystemExit("ZIP64 locator missing")
        _, _, eocd64_off, _ = struct.unpack_from("<IIQI", tail, j)
        zip64 = True
        # EOCD64 may be outside the cached tail if the archive is huge
        if eocd64_off < total - len(tail):
            return -1, -1, -1, eocd64_off  # caller refetches
        rel = eocd64_off - (total - len(tail))
        (sig, _sz, _ver, _ver_needed, _disk, _cd_disk, n_disk64, n_total64,
         cd_size64, cd_off64) = struct.unpack_from("<IIQQIIQQQQ", tail, rel)
        if sig != struct.unpack("<I", EOCD64_SIG)[0]:
            raise SystemExit("bad ZIP64 EOCD signature")
        return cd_off64, cd_size64, n_total64, 0
    return cd_off, cd_size, n_total, 0


def parse_cd(cd: bytes) -> list[dict]:
    entries, p = [], 0
    while p + 46 <= len(cd) and cd[p:p + 4] == CD_SIG:
        (_sig, _ver_made, _ver_need, _flags, method, _time, _date, crc,
         csize, usize, nlen, elen, clen, _disk, _iattr, eattr,
         lh_off) = struct.unpack_from("<IHHHHHHIIIHHHHHII", cd, p)
        name = cd[p + 46:p + 46 + nlen].decode("utf-8", "replace")
        extra = cd[p + 46 + nlen:p + 46 + nlen + elen]
        if csize == 0xFFFFFFFF or usize == 0xFFFFFFFF or lh_off == 0xFFFFFFFF:
            # ZIP64 extra (0x0001): usize, csize, lh_off (any subset present)
            q = 0
            while q + 4 <= len(extra):
                hid, sz = struct.unpack_from("<HH", extra, q)
                body = extra[q + 4:q + 4 + sz]
                if hid == 0x0001:
                    k = 0
                    if usize == 0xFFFFFFFF:
                        usize = struct.unpack_from("<Q", body, k)[0]; k += 8
                    if csize == 0xFFFFFFFF:
                        csize = struct.unpack_from("<Q", body, k)[0]; k += 8
                    if lh_off == 0xFFFFFFFF:
                        lh_off = struct.unpack_from("<Q", body, k)[0]
                    break
                q += 4 + sz
        entries.append({
            "name": name, "method": method, "crc": crc,
            "csize": csize, "usize": usize, "lh_off": lh_off,
        })
        p += 46 + nlen + elen + clen
    return entries


def cache_path(url: str) -> pathlib.Path:
    import hashlib
    h = hashlib.sha256(url.encode()).hexdigest()[:16]
    CACHE.mkdir(parents=True, exist_ok=True)
    return CACHE / f"{h}.json"


def build_index(url: str) -> list[dict]:
    s = requests.Session()
    total = head_total(s, url)
    tail = range_get(s, url, max(0, total - 65557), total - 1)
    cd_off, cd_size, n_ent, zip64 = find_eocd(tail, total)
    if cd_off == -1:  # EOCD64 was outside the tail
        eocd64_off = zip64
        z = range_get(s, url, eocd64_off, eocd64_off + 55)
        (_sig, _sz, _ver, _ver_needed, _disk, _cd_disk, _n_disk, n_ent,
         cd_size, cd_off) = struct.unpack_from("<IIQQIIQQQQ", z, 0)
    print(f"archive: {total:,} B, {n_ent:,} entries, CD at {cd_off:,} (+{cd_size:,})")
    cd = range_get(s, url, cd_off, cd_off + cd_size - 1)
    entries = parse_cd(cd)
    if len(entries) != n_ent:
        print(f"warning: parsed {len(entries)} != header {n_ent}")
    cache_path(url).write_text(
        json.dumps({"url": url, "total": total, "entries": entries}),
        encoding="utf-8")
    print(f"indexed {len(entries):,} entries -> {cache_path(url)}")
    return entries


def load_index(url: str | None) -> dict:
    if url and url != "-":
        p = cache_path(url)
        if not p.exists():
            return {"url": url, "entries": build_index(url)}
        return json.loads(p.read_text(encoding="utf-8"))
    cands = sorted(CACHE.glob("*.json"), key=lambda p: p.stat().st_mtime)
    if not cands:
        raise SystemExit("no cached index; run `index <url>` first")
    return json.loads(cands[-1].read_text(encoding="utf-8"))


def extract(url: str, ent: dict, out: pathlib.Path) -> None:
    s = requests.Session()
    lh = range_get(s, url, ent["lh_off"], ent["lh_off"] + 29)
    if lh[:4] != LH_SIG:
        raise SystemExit(f"bad local header at {ent['lh_off']}")
    nlen, elen = struct.unpack_from("<HH", lh, 26)
    data_off = ent["lh_off"] + 30 + nlen + elen
    blob = b""
    got = 0
    while got < ent["csize"]:
        piece = range_get(s, url, data_off + got,
                          min(data_off + ent["csize"], data_off + got + 4 << 20) - 1)
        blob += piece
        got += len(piece)
        print(f"  fetched {got:,}/{ent['csize']:,}", end="\r")
    print()
    if ent["method"] == 0:
        data = blob
    elif ent["method"] == 8:
        data = zlib.decompress(blob, -15)
    else:
        raise SystemExit(f"unsupported compression method {ent['method']}")
    crc = binascii.crc32(data) & 0xFFFFFFFF
    if crc != ent["crc"]:
        raise SystemExit(f"CRC mismatch: {crc:08x} != {ent['crc']:08x}")
    if len(data) != ent["usize"]:
        raise SystemExit(f"size mismatch: {len(data)} != {ent['usize']}")
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_bytes(data)
    print(f"wrote {out} ({len(data):,} B, crc ok)")


def main() -> int:
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="cmd", required=True)

    p = sub.add_parser("index"); p.add_argument("url")
    p = sub.add_parser("list")
    p.add_argument("url"); p.add_argument("-g", "--glob", default="*")
    p = sub.add_parser("info")
    p.add_argument("url"); p.add_argument("entry")
    p = sub.add_parser("extract")
    p.add_argument("url"); p.add_argument("entry")
    p.add_argument("-o", "--out", default=None)

    a = ap.parse_args()
    if a.cmd == "index":
        build_index(a.url)
        return 0
    idx = load_index(None if a.url == "-" else a.url)
    url = idx["url"]
    if a.cmd == "list":
        rx = re.compile("^" + re.escape(a.glob).replace(r"\*", ".*").replace(r"\?", ".") + "$")
        hits = [e for e in idx["entries"] if rx.match(e["name"])]
        for e in hits:
            print(f"{e['usize']:>12,}  {e['name']}")
        print(f"-- {len(hits):,} of {len(idx['entries']):,}")
        return 0
    match = [e for e in idx["entries"] if e["name"] == a.entry]
    if not match:
        # allow suffix match
        match = [e for e in idx["entries"] if e["name"].endswith(a.entry)]
    if not match:
        print("entry not found; closest:", file=sys.stderr)
        for e in [e for e in idx["entries"] if a.entry.lower() in e["name"].lower()][:10]:
            print("  ", e["name"], file=sys.stderr)
        return 1
    if len(match) > 1:
        print("ambiguous, be more specific:", file=sys.stderr)
        for e in match[:10]:
            print("  ", e["name"], file=sys.stderr)
        return 1
    ent = match[0]
    if a.cmd == "info":
        print(json.dumps(ent, indent=2))
        return 0
    out = pathlib.Path(a.out) if a.out else pathlib.Path(ent["name"]).name
    extract(url, ent, out)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
