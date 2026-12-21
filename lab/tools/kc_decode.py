"""Decode 24C69 kernelcache to mach-o; verify/decode 24B156 side for the diff.
Saves: D:\\Pentesting\\rea\\tmp\\opencode\\ipsw\\kernelcache.24C69.macho
       (24B156 decoded only if lab/pulled/kernelcache.24B156.bin isn't already mach-o)
Evidence: lab/logs/kc_decode.txt
"""
import pathlib

from pyimg4 import IM4P

LOG = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\kc_decode.txt")
MACHO_MAGIC = (b"\xcf\xfa\xed\xfe", b"\xce\xfa\xed\xfe", b"\xca\xfe\xba\xbe")
lines = []


def log(s: str) -> None:
    print(s)
    lines.append(s)


def decode(src: pathlib.Path, dst: pathlib.Path) -> None:
    data = src.read_bytes()
    if data[:4] in MACHO_MAGIC:
        log(f"{src.name}: already mach-o ({len(data)})")
        if src != dst:
            dst.write_bytes(data)
        return
    im4p = IM4P(data)
    log(f"{src.name}: fourcc={im4p.fourcc!r} payload={len(im4p.payload.data)}")
    if im4p.payload.data[:4] not in MACHO_MAGIC:
        im4p.payload.decompress()
        log(f"  decompressed -> {len(im4p.payload.data)}")
    d = im4p.payload.data
    if d[:4] not in MACHO_MAGIC:
        raise RuntimeError(f"still not mach-o: {d[:4].hex()}")
    dst.write_bytes(d)
    log(f"  saved {dst} ({dst.stat().st_size})")


def main() -> int:
    ipsw = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\ipsw")
    pulled = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled")
    decode(ipsw / "kernelcache.release.iphone13", ipsw / "kernelcache.24C69.macho")
    src24 = pulled / "kernelcache.24B156.bin"
    if src24.exists():
        head = src24.read_bytes()[:4]
        log(f"24B156.bin head={head.hex()} size={src24.stat().st_size}")
        if head in MACHO_MAGIC:
            log("24B156.bin is already mach-o -> use directly")
        else:
            decode(src24, ipsw / "kernelcache.24B156.macho")
    # sanity: compare file types
    for p in sorted(ipsw.glob("kernelcache*")):
        log(f"{p.name}: {p.stat().st_size} head={p.read_bytes()[:4].hex()}")
    LOG.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
