"""Read an Apple IPSW's ZIP central directory over HTTP without downloading it.

Apple restore images are standard ZIPs. This tool fetches only the tail (EOCD /
ZIP64 locator) and the central directory, then prints the entries relevant to
static analysis: BuildManifest.plist, kernelcache, and the root filesystem DMG.

Usage:
    python lab/tools/ipsw_index.py [url]
Evidence:
    lab/snapshots/ipsw-index-<stamp>.json
"""
from __future__ import annotations

import json
import pathlib
import struct
import sys

import requests

URL = ("https://updates.cdn-apple.com/2026FallFCS/"
       "b7f407dc-c729-4c40-8d78-f9d3b4114bc8/"
       "iPhone13,2,iPhone13,3_27.2.1_24B156_Restore.ipsw")

ROOT = pathlib.Path(__file__).resolve().parents[2]


def fetch_range(session: requests.Session, url: str, start: int, end: int) -> bytes:
    r = session.get(url, headers={"Range": f"bytes={start}-{end}"}, timeout=120)
    r.raise_for_status()
    if r.status_code != 206:
        raise RuntimeError(f"server ignored Range: HTTP {r.status_code}")
    return r.content


def find_eocd(tail: bytes) -> tuple[int, int, int]:
    """Return (cd_offset, cd_size, entries) from EOCD in the fetched tail."""
    sig = b"PK\x05\x06"
    pos = tail.rfind(sig)
    if pos < 0:
        raise RuntimeError("EOCD not found in tail")
    _, disk, cd_disk, n_disk, n_total, cd_size, cd_offset, clen = struct.unpack_from(
        "<IHHHHIIH", tail, pos)
    return cd_offset, cd_size, n_total


def parse_central(directory: bytes) -> list[dict]:
    entries = []
    pos = 0
    while pos + 46 <= len(directory):
        if directory[pos:pos + 4] != b"PK\x01\x02":
            break
        (_, _, _, _, method, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, name_len,
         extra_len, comment_len, _, _, _, offset) = struct.unpack_from("<IHHHHHHxxxxxxx", directory, pos)
        # The format string above is not used; parse explicit fields instead.
        pos += 46
    return entries


def apply_zip64_extra(extra: bytes, usize: int, csize: int, offset: int):
    """Replace 0xFFFFFFFF fields with values from the ZIP64 extra block."""
    pos = 0
    while pos + 4 <= len(extra):
        hid, hlen = struct.unpack_from("<HH", extra, pos)
        data = extra[pos + 4:pos + 4 + hlen]
        if hid == 0x0001:
            cur = 0
            if usize == 0xFFFFFFFF and cur + 8 <= len(data):
                usize = struct.unpack_from("<Q", data, cur)[0]
                cur += 8
            if csize == 0xFFFFFFFF and cur + 8 <= len(data):
                csize = struct.unpack_from("<Q", data, cur)[0]
                cur += 8
            if offset == 0xFFFFFFFF and cur + 8 <= len(data):
                offset = struct.unpack_from("<Q", data, cur)[0]
                cur += 8
            break
        pos += 4 + hlen
    return usize, csize, offset


def entry_data_offset(s: requests.Session, url: str, entry: dict) -> int:
    """Read the local header and return the offset of the entry's data."""
    start = entry["offset"]
    local = fetch_range(s, url, start, start + 29)
    if local[:4] != b"PK\x03\x04":
        raise RuntimeError(f"local header signature mismatch for {entry['name']}")
    name_len, extra_len = struct.unpack_from("<HH", local, 26)
    return start + 30 + name_len + extra_len


def extract_entry(s: requests.Session, url: str, entry: dict, out: pathlib.Path) -> int:
    """Fetch one entry by byte range, decompress it, and write it to disk."""
    data_off = entry_data_offset(s, url, entry)
    raw = fetch_range(s, url, data_off, data_off + entry["csize"] - 1)
    if entry["method"] == 0:
        data = raw
    elif entry["method"] == 8:
        data = __import__("zlib").decompress(raw, -15)
    else:
        raise RuntimeError(f"unsupported method {entry['method']}")
    if len(data) != entry["usize"]:
        raise RuntimeError(f"size mismatch: got {len(data)}, expected {entry['usize']}")
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_bytes(data)
    return len(data)


def find_entry(entries: list[dict], name: str) -> dict:
    for e in entries:
        if e["name"] == name:
            return e
    raise KeyError(name)


def parse_central_simple(directory: bytes) -> list[dict]:
    entries = []
    pos = 0
    while pos + 46 <= len(directory) and directory[pos:pos + 4] == b"PK\x01\x02":
        (sig, ver_made, ver_need, flags, method, mtime, mdate, crc, csize, usize,
         name_len, extra_len, comment_len, disk, iattr, eattr, offset) = struct.unpack_from(
            "<IHHHHHHIIIHHHHHII", directory, pos)
        name_start = pos + 46
        name = directory[name_start:name_start + name_len].decode("utf-8", "replace")
        extra = directory[name_start + name_len:name_start + name_len + extra_len]
        if 0xFFFFFFFF in (csize, usize, offset):
            usize, csize, offset = apply_zip64_extra(extra, usize, csize, offset)
        entries.append({
            "name": name,
            "method": method,
            "flags": flags,
            "csize": csize,
            "usize": usize,
            "offset": offset,
        })
        pos = name_start + name_len + extra_len + comment_len
    return entries


def get_entries(s: requests.Session, url: str) -> tuple[int, list[dict]]:
    head = s.head(url, timeout=60)
    head.raise_for_status()
    size = int(head.headers["Content-Length"])
    tail = fetch_range(s, url, max(0, size - 65536), size - 1)
    cd_offset, cd_size, n_total = find_eocd(tail)
    if cd_offset == 0xFFFFFFFF or cd_size == 0xFFFFFFFF or n_total == 0xFFFF:
        loc = tail.rfind(b"PK\x06\x07")
        if loc < 0:
            raise RuntimeError("ZIP64 locator not found")
        z64_off = struct.unpack_from("<Q", tail, loc + 8)[0]
        z64 = fetch_range(s, url, z64_off, z64_off + 55)
        if z64[:4] != b"PK\x06\x06":
            raise RuntimeError("ZIP64 EOCD signature mismatch")
        _, _, _, _, _, _, _, total, cd_size64, cd_off64 = struct.unpack_from(
            "<IQHHIIQQQQ", z64, 0)
        n_total, cd_size, cd_offset = total, cd_size64, cd_off64
    directory = fetch_range(s, url, cd_offset, cd_offset + cd_size - 1)
    return size, parse_central_simple(directory)


def extract_mode(names: list[str], outdir: pathlib.Path, url: str) -> int:
    s = requests.Session()
    size, entries = get_entries(s, url)
    print(f"[*] {len(entries)} entries, image {size / 1e9:.2f} GB")
    for name in names:
        entry = find_entry(entries, name)
        out = outdir / pathlib.Path(name).name
        written = extract_entry(s, url, entry, out)
        print(f"[*] {name} -> {out} ({written / 1e6:.1f} MB)")
    return 0


def main() -> int:
    if len(sys.argv) >= 4 and sys.argv[1] == "--extract":
        return extract_mode(sys.argv[2].split(","), pathlib.Path(sys.argv[3]), URL)
    url = sys.argv[1] if len(sys.argv) > 1 else URL
    s = requests.Session()
    head = s.head(url, timeout=60)
    head.raise_for_status()
    size = int(head.headers["Content-Length"])
    print(f"[*] url={url}")
    print(f"[*] content-length={size} ({size / 1e9:.2f} GB) ranges={head.headers.get('Accept-Ranges')}")

    tail = fetch_range(s, url, max(0, size - 65536), size - 1)
    cd_offset, cd_size, n_total = find_eocd(tail)
    print(f"[*] EOCD: entries={n_total} cd_offset={cd_offset} cd_size={cd_size}")

    if cd_offset == 0xFFFFFFFF or cd_size == 0xFFFFFFFF or n_total == 0xFFFF:
        # ZIP64: locator sits 20 bytes before EOCD, record before that.
        loc = tail.rfind(b"PK\x06\x07")
        if loc < 0:
            raise RuntimeError("ZIP64 locator not found")
        z64_off = struct.unpack_from("<Q", tail, loc + 8)[0]
        z64 = fetch_range(s, url, z64_off, z64_off + 55)
        if z64[:4] != b"PK\x06\x06":
            raise RuntimeError("ZIP64 EOCD signature mismatch")
        (_, _, _, _, _, _, _, total, cd_size64, cd_off64) = struct.unpack_from(
            "<IQHHIIQQQQ", z64, 0)
        n_total, cd_size, cd_offset = total, cd_size64, cd_off64
        print(f"[*] ZIP64: entries={n_total} cd_offset={cd_offset} cd_size={cd_size}")

    directory = fetch_range(s, url, cd_offset, cd_offset + cd_size - 1)
    entries = parse_central_simple(directory)
    print(f"[*] parsed entries: {len(entries)}")

    picks = []
    for e in entries:
        low = e["name"].lower()
        if (low.endswith(".dmg") or "kernelcache" in low or low.endswith("buildmanifest.plist")
                or low.endswith("buildmanifesto.plist") or low.endswith(".im4p") and "kernel" in low):
            picks.append(e)
    print("\n[*] entries of interest:")
    for e in picks:
        print(f"    {e['name']}\n        method={e['method']} csize={e['csize']/1e9:.2f}GB "
              f"usize={e['usize']/1e9:.2f}GB offset={e['offset']}")

    out = {"url": url, "size": size, "entries_total": len(entries),
           "interesting": picks, "all_names": [e["name"] for e in entries]}
    path = ROOT / "lab" / "snapshots" / f"ipsw-index-{__import__('time').strftime('%Y%m%d-%H%M%S')}.json"
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(out, indent=1) + "\n", encoding="utf-8")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
