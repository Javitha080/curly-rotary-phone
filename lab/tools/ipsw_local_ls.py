"""List local ZIP headers in a (possibly truncated) IPSW without needing the central directory."""
import os
import struct
import sys


def main(path):
    size = os.path.getsize(path)
    print(f"file: {path}")
    print(f"size: {size} (0x{size:x})")
    off = 0
    count = 0
    with open(path, "rb") as f:
        while off + 30 <= size:
            f.seek(off)
            sig = f.read(4)
            if sig != b"PK\x03\x04":
                f.seek(off)
                chunk = f.read(min(1 << 20, size - off))
                idx = chunk.find(b"PK\x03\x04")
                if idx < 0:
                    print(f"no further local headers after 0x{off:x}")
                    break
                print(f"gap 0x{off:x} -> 0x{off + idx:x} ({idx} bytes)")
                off += idx
                continue
            hdr = f.read(26)
            if len(hdr) < 26:
                print(f"truncated header at 0x{off:x}")
                break
            (ver, flags, method, mtime, mdate, crc, csize, usize, nlen, xlen) = struct.unpack(
                "<HHHHHIIIHH", hdr
            )
            name = f.read(nlen).decode("utf-8", "replace")
            data_off = off + 30 + nlen + xlen
            end = data_off + csize
            state = "OK" if end <= size else "TRUNCATED"
            print(
                f"[{count:3d}] 0x{off:09x} {name} method={method} flags=0x{flags:x} "
                f"csize={csize} usize={usize} data=0x{data_off:x} end=0x{end:x} {state}"
            )
            count += 1
            if csize == 0 and (flags & 0x08):
                print("  (streamed entry, cannot advance reliably)")
                break
            off = end
    print(f"entries scanned: {count}; final offset 0x{off:x}; remaining {size - off}")


if __name__ == "__main__":
    main(sys.argv[1])
