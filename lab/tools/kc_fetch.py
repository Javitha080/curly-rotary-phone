"""Fetch one kernelcache out of an IPSW by byte range and decompress it.

Usage:
    python lab/tools/kc_fetch.py <ipsw-url> <buildid>
"""
from __future__ import annotations

import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))

import ipsw_index as I


def main() -> int:
    if len(sys.argv) < 3:
        print(__doc__)
        return 2
    url, build = sys.argv[1], sys.argv[2]
    name = "kernelcache.release.iphone13"
    s = I.requests.Session()
    size, entries = I.get_entries(s, url)
    e = I.find_entry(entries, name)
    print(f"[*] {build}: {len(entries)} entries, image {size/1e9:.3f} GB")
    print(f"[*] {name}: csize={e['csize']/1e6:.1f} MB usize={e['usize']/1e6:.1f} MB")
    out = pathlib.Path("lab/pulled") / f"kernelcache.{build}.raw"
    if not out.exists():
        written = I.extract_entry(s, url, e, out)
        print(f"[*] wrote {out} ({written} bytes)")
    else:
        print(f"[*] exists {out}")

    import lzfse
    data = out.read_bytes()
    idx = data.find(b"bvx2")
    if idx < 0:
        raise SystemExit("bvx2 magic not found")
    dec = lzfse.decompress(data[idx:])
    dst = pathlib.Path("lab/pulled") / f"kernelcache.{build}.bin"
    dst.write_bytes(dec)
    print(f"[*] decompressed {dst} ({len(dec)} bytes, header {dec[:8].hex()})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
