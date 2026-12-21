#!/usr/bin/env python3
"""Report sha256, size, Darwin version, and DTPlatformBuild values for kernelcache files."""
import hashlib
import re
import sys


def main(paths):
    for p in paths:
        try:
            with open(p, "rb") as fh:
                d = fh.read()
        except Exception as e:
            print("%s ERR %s" % (p, e))
            continue
        h = hashlib.sha256(d).hexdigest().upper()
        vers = []
        m = re.search(rb"Darwin Kernel Version [0-9.]+:[^\x00]{0,160}?root:xnu-[0-9.~]+/[A-Z0-9_]+", d)
        if m:
            vers.append(m.group().decode("latin1"))
        builds = []
        for b in re.finditer(rb"<key>DTPlatformBuild</key>.{0,16}?<string>([^<]{1,32})</string>", d, re.S):
            v = b.group(1).decode("latin1")
            if v not in builds:
                builds.append(v)
        # segment name presence
        segs = [s for s in (b"__DATA_SPTM", b"__PRELINK_TEXT", b"__TEXT_BOOT_EXEC") if s in d]
        print("%s\n  size=%d sha256=%s\n  ver=%s\n  DTPlatformBuild=%s\n  segs=%s" % (
            p, len(d), h, vers[:1], builds[:8], [s.decode() for s in segs]))


if __name__ == "__main__":
    main(sys.argv[1:])
