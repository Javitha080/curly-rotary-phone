"""Range-extract files from Apple's 24C69 IPSW WITHOUT downloading the bundle.

IPSW = ZIP. Fetch only: (1) zip64 EOCD/central directory (~64KB), (2) the
target entry's bytes via HTTP Range. Target: kernelcache (kernel CVE diffs
24B156 vs 24C69) + BuildManifest.plist.

Evidence: D:\\Pentesting\\rea\\tmp\\opencode\\ipsw\\ + lab/logs/ipsw_range_extract.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys
import urllib.request

URL = ("https://updates.cdn-apple.com/2026FallFCS/8b87647e-035e-4827-8617-baadd0514721/"
       "iPhone13,2,iPhone13,3_27.3_24C69_Restore.ipsw")
OUT = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\ipsw")
CHUNK = 1 << 20


def fetch(start: int, end: int) -> tuple[dict, bytes]:
    """Inclusive byte range GET -> (headers, body)."""
    req = urllib.request.Request(URL, headers={"Range": f"bytes={start}-{end}"})
    with urllib.request.urlopen(req, timeout=120) as r:
        return dict(r.headers), r.read()


def get_total() -> int:
    try:
        req = urllib.request.Request(URL, method="HEAD")
        with urllib.request.urlopen(req, timeout=30) as r:
            return int(r.headers["Content-Length"])
    except Exception:
        h, _ = fetch(0, 0)
        # Content-Range: bytes 0-0/11708773936
        return int(h.get("Content-Range", "/0").rsplit("/", 1)[1])


def parse_central_dir(total: int) -> dict[str, tuple[int, int, int, int]]:
    """-> {name: (method, csize, usize, local_header_off)}"""
    tail_start = max(0, total - 66000)
    _, tail = fetch(tail_start, total - 1)
    i = tail.rfind(b"PK\x05\x06")
    if i < 0:
        raise RuntimeError("EOCD not found")
    eocd = struct.unpack_from("<IHHHHIIH", tail, i)
    ntotal, cdsize, cdoff = eocd[4], eocd[5], eocd[6]
    # zip64: locator sits 20 bytes before EOCD
    if i >= 20 and tail[i - 20:i - 16] == b"PK\x06\x07":
        z64off = struct.unpack_from("<Q", tail, i - 12)[0]
        _, z = fetch(z64off, z64off + 55)
        if z[:4] != b"PK\x06\x06":
            raise RuntimeError("zip64 EOCD bad sig")
        ntotal = struct.unpack_from("<Q", z, 32)[0]
        cdsize = struct.unpack_from("<Q", z, 40)[0]
        cdoff = struct.unpack_from("<Q", z, 48)[0]
        print(f"zip64: entries={ntotal} cd_size={cdsize} cd_off={cdoff}")
    else:
        print(f"zip: entries={ntotal} cd_size={cdsize} cd_off={cdoff}")
    _, cd = fetch(cdoff, cdoff + cdsize - 1)
    entries: dict[str, tuple[int, int, int, int]] = {}
    pos = 0
    while pos + 46 <= len(cd) and cd[pos:pos + 4] == b"PK\x01\x02":
        (sig, vmade, vneed, flag, method, mtime, mdate, crc, csize, usize,
         fnl, exl, coml, disk, iattr, eattr, lofs) = struct.unpack_from("<IHHHHHHIIIHHHHHII", cd, pos)
        name = cd[pos + 46:pos + 46 + fnl].decode("utf-8", "replace")
        extra = cd[pos + 46 + fnl:pos + 46 + fnl + exl]
        # zip64 extra (id 0x0001) holds fields that were 0xFFFFFFFF
        if usize == 0xFFFFFFFF or csize == 0xFFFFFFFF or lofs == 0xFFFFFFFF:
            epos = 0
            while epos + 4 <= len(extra):
                eid, elen = struct.unpack_from("<HH", extra, epos)
                body = extra[epos + 4:epos + 4 + elen]
                if eid == 0x0001:
                    b = 0
                    if usize == 0xFFFFFFFF:
                        usize = struct.unpack_from("<Q", body, b)[0]; b += 8
                    if csize == 0xFFFFFFFF:
                        csize = struct.unpack_from("<Q", body, b)[0]; b += 8
                    if lofs == 0xFFFFFFFF:
                        lofs = struct.unpack_from("<Q", body, b)[0]; b += 8
                epos += 4 + elen
        entries[name] = (method, csize, usize, lofs)
        pos += 46 + fnl + exl + coml
    print(f"parsed {len(entries)} entries")
    return entries


def extract(entries: dict, name: str) -> pathlib.Path:
    method, csize, usize, lofs = entries[name]
    print(f"{name}: method={method} csize={csize} usize={usize} off={lofs}")
    lh = fetch(lofs, lofs + 29)[1]
    if lh[:4] != b"PK\x03\x04":
        raise RuntimeError(f"bad local header for {name}")
    fnl, exl = struct.unpack_from("<HH", lh, 26)
    data_off = lofs + 30 + fnl + exl
    out = OUT / pathlib.PurePosixPath(name).name
    OUT.mkdir(parents=True, exist_ok=True)
    if method == 0:
        remaining, pos = csize, 0
        with open(out, "wb") as f:
            while remaining:
                take = min(CHUNK, remaining)
                _, chunk = fetch(data_off + pos, data_off + pos + take - 1)
                f.write(chunk)
                pos += take
                remaining -= take
                print(f"  stored {pos}/{csize}")
    elif method == 8:
        import zlib
        d = zlib.decompressobj(-15)
        remaining, pos, wrote = csize, 0, 0
        with open(out, "wb") as f:
            while remaining:
                take = min(CHUNK, remaining)
                _, chunk = fetch(data_off + pos, data_off + pos + take - 1)
                raw = d.decompress(chunk)
                f.write(raw)
                wrote += len(raw)
                pos += take
                remaining -= take
                print(f"  compressed {pos}/{csize} -> raw {wrote}/{usize}")
            raw = d.flush()
            f.write(raw)
            wrote += len(raw)
        if wrote != usize:
            print(f"  WARNING size mismatch: got {wrote} want {usize}")
    else:
        raise RuntimeError(f"unsupported method {method}")
    print(f"saved {out} ({out.stat().st_size} bytes)")
    return out


def try_img4(path: pathlib.Path) -> None:
    """Best-effort IM4P payload extraction (kernelcache is an IMG4)."""
    data = path.read_bytes()
    print(f"magic: {data[:8]!r}")
    try:
        from pyimg4 import IM4P  # type: ignore
    except Exception as e:
        print(f"pyimg4 unavailable: {e}")
        return
    try:
        im4p = IM4P.load(data)
        print(f"IM4P type={getattr(im4p, 'type', '?')} "
              f"props={[p for p in dir(im4p) if not p.startswith('_')]}")
        payload = im4p.payload
        raw = payload.data if hasattr(payload, "data") else bytes(payload)
        print(f"payload {len(raw)} bytes, magic {raw[:4]!r}")
        if raw[:4] not in (b"\xcf\xfa\xed\xfe", b"\xce\xfa\xed\xfe"):
            # compressed kernel payload -> try decode
            if hasattr(im4p, "decode"):
                im4p.decode()
                payload = im4p.payload
                raw = payload.data if hasattr(payload, "data") else bytes(payload)
                print(f"decoded payload {len(raw)} bytes, magic {raw[:4]!r}")
        out = path.with_suffix(".macho")
        out.write_bytes(raw)
        print(f"saved {out}")
    except Exception as e:
        print(f"img4 decode failed: {type(e).__name__}: {e}")


def main() -> int:
    total = get_total()
    print(f"IPSW size: {total} bytes ({total / 1e9:.2f} GB)")
    entries = parse_central_dir(total)
    kc = sorted(n for n in entries if "kernelcache" in n.lower())
    print(f"kernelcache entries: {kc}")
    saved = []
    for n in kc[:1] + ["BuildManifest.plist"]:
        if n in entries:
            saved.append(extract(entries, n))
    for p in saved:
        if "kernelcache" in p.name:
            try_img4(p)
    return 0


if __name__ == "__main__":
    sys.exit(main())
