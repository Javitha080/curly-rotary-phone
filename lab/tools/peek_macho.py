#!/usr/bin/env python3
"""Read pointers/strings/constant objects out of a thin arm64 Mach-O by VA.

Handles dyld chained fixups (DYLD_CHAINED_PTR_64 / ARM64E rebases).

Usage:
  python peek_macho.py <binary> <va-hex> [count]
  python peek_macho.py <binary> <va-hex> --array
  python peek_macho.py <binary> <va-hex> --qwords N

Modes:
  default  : treat VA as __NSCFConstantString / cstring and decode
  --array  : treat VA as __NSConstantArray (isa,count,inline object ptrs)
  --qwords : print N raw qwords with best-effort decoding of each
"""
import struct
import sys

LC_SEGMENT_64 = 0x19


def load(path):
    data = open(path, "rb").read()
    if len(data) < 32:
        raise SystemExit("too small")
    magic = struct.unpack_from("<I", data, 0)[0]
    if magic != 0xFEEDFACF:
        raise SystemExit(f"not a thin 64-bit little-endian Mach-O (magic {magic:#x})")
    ncmds = struct.unpack_from("<I", data, 16)[0]
    off = 32
    segs = []
    base = None
    for _ in range(ncmds):
        if off + 8 > len(data):
            break
        cmd, cmdsize = struct.unpack_from("<II", data, off)
        if cmd == LC_SEGMENT_64 and off + 72 <= len(data):
            segname = data[off + 8:off + 24].split(b"\0")[0].decode("ascii", "replace")
            vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", data, off + 24)
            segs.append((segname, vmaddr, vmsize, fileoff, filesize))
            if segname == "__TEXT" and base is None:
                base = vmaddr
        if cmdsize <= 0:
            break
        off += cmdsize
    if base is None:
        base = min(s[1] for s in segs)
    return data, segs, base


def va2off(segs, va):
    for _name, vmaddr, vmsize, fileoff, filesize in segs:
        if vmaddr <= va < vmaddr + vmsize:
            delta = va - vmaddr
            if delta < filesize:
                return fileoff + delta
            return None
    return None


def u64(data, off):
    return struct.unpack_from("<Q", data, off)[0]


def cstr(data, off, maxlen=1024):
    end = data.find(b"\0", off, min(len(data), off + maxlen))
    if end < 0:
        end = min(len(data), off + maxlen)
    return data[off:end].decode("utf-8", "replace")


def chain_target(q, base):
    """Resolve a DYLD_CHAINED_PTR_64 rebase; None for a bind."""
    if q == 0:
        return None
    if q & (1 << 63):
        return None
    return base + (q & 0xFFFFFFFFF)


def decode(segs, data, q, base):
    """Return (kind, value) for an encoded/chained pointer qword."""
    if q == 0:
        return "null", ""
    if q & (1 << 63):
        return "bind", f"0x{q:016x}"
    p = chain_target(q, base)
    o = va2off(segs, p)
    if o is None:
        return "unmapped", f"0x{p:x}"
    # constant string: isa(bind), flags, dataptr(chain), length
    if o + 32 <= len(data):
        _isa, flags, dq, ln = struct.unpack_from("<QQQQ", data, o)
        dp = chain_target(dq, base)
        if dp is not None and 0 < ln <= 4096:
            do = va2off(segs, dp)
            if do is not None and do + ln <= len(data):
                raw = data[do:do + ln]
                try:
                    txt = raw.decode("utf-8")
                    if all(ch.isprintable() or ch in "\r\n\t" for ch in txt):
                        return "string", txt
                except UnicodeDecodeError:
                    pass
    # direct cstring
    s = cstr(data, o, 256)
    if s and s.isprintable():
        return "cstr", s
    return "obj", f"0x{p:x} flags=" + ""


def main():
    if len(sys.argv) < 3:
        raise SystemExit(__doc__)
    path = sys.argv[1]
    va = int(sys.argv[2], 16)
    data, segs, base = load(path)
    mode = "default"
    count = 1
    for a in sys.argv[3:]:
        if a == "--array":
            mode = "array"
        elif a == "--qwords":
            mode = "qwords"
        else:
            try:
                count = int(a, 0)
            except ValueError:
                raise SystemExit(f"bad arg {a}")

    o = va2off(segs, va)
    if o is None:
        raise SystemExit("VA not mapped")

    if mode == "array":
        raw_isa = u64(data, o)
        n = u64(data, o + 8)
        print(f"array isa={{raw_isa:#018x}} count={n}")
        if n > 4096:
            print("count implausible; dumping first 32 qwords instead")
            for i in range(32):
                q = u64(data, o + 8 * i)
                k, v = decode(segs, data, q, base)
                print(f"[{i:2}] {q:#018x} {k:10} {v[:200]}")
            return
        for i in range(n):
            q = u64(data, o + 16 + 8 * i)
            k, v = decode(segs, data, q, base)
            print(f"[{i:2}] {q:#018x} {k:10} {v}")
    elif mode == "qwords":
        for i in range(count):
            q = u64(data, o + 8 * i)
            k, v = decode(segs, data, q, base)
            print(f"{va + 8 * i:#018x} {q:#018x} {k:10} {v[:200]}")
    else:
        k, v = decode(segs, data, u64(data, o), base)
        print(f"{va:#x} raw={u64(data, o):#018x} {k}: {v}")


if __name__ == "__main__":
    main()
