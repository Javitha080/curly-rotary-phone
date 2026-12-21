"""hact_strsweep.py - all cstrings containing 'hactiv' (case-insensitive)
in mobileactivationd + lockdownd, with VA. Finds lever names we haven't decoded
(boot-arg set side, override files, gestalt keys).
"""
import struct

BINS = {
    "mobileactivationd": r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd",
    "lockdownd": r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd",
}


def va2off_factory(data):
    ncmds = struct.unpack_from("<I", data, 16)[0]
    off = 32
    segs = []
    for _ in range(ncmds):
        cmd, cmdsz = struct.unpack_from("<II", data, off)
        if cmd == 0x19:
            vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", data, off + 24)
            segs.append((vmaddr, fileoff, filesize))
        off += cmdsz

    def va2off(va):
        for vmaddr, fileoff, filesize in segs:
            if vmaddr <= va < vmaddr + filesize:
                return fileoff + (va - vmaddr)
        return None
    return va2off


for name, path in BINS.items():
    data = open(path, "rb").read()
    va2off = va2off_factory(data)
    # find __cstring / __TEXT cstring region via segment walk: scan whole file,
    # map file offset -> va via segments, print hits
    ncmds = struct.unpack_from("<I", data, 16)[0]
    off = 32
    segs = []
    for _ in range(ncmds):
        cmd, cmdsz = struct.unpack_from("<II", data, off)
        if cmd == 0x19:
            vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", data, off + 24)
            segname = data[off + 8:off + 24].split(b"\0")[0].decode()
            segs.append((vmaddr, fileoff, filesize, segname))
        off += cmdsz

    print(f"== {name} ==")
    needle = b"hactiv"
    start = 0
    hits = 0
    while True:
        i = data.find(needle, start)
        if i < 0:
            break
        start = i + 1
        # expand to full cstring
        s = i
        while s > 0 and data[s - 1] != 0:
            s -= 1
        e = i
        while e < len(data) and data[e] != 0:
            e += 1
        raw = data[s:e]
        try:
            txt = raw.decode("utf-8")
        except UnicodeDecodeError:
            continue
        if not (32 <= min(raw) and max(raw) < 127):
            continue
        # file offset -> VA
        va = None
        for vmaddr, fileoff, filesize, segname in segs:
            if fileoff <= s < fileoff + filesize:
                va = vmaddr + (s - fileoff)
                break
        print(f"  0x{va:x}: {txt[:180]}" if va else f"  (no va @0x{s:x}): {txt[:180]}")
        hits += 1
    print(f"  ({hits} hits)\n")
