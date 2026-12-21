#!/usr/bin/env python3
"""Dump symbol-like strings from a Mach-O __LINKEDIT range matching keywords."""
import re
import sys


def main(path, start, length, *keys):
    d = open(path, "rb").read()
    s = int(start, 0)
    blob = d[s:s + int(length, 0)]
    hits = []
    for m in re.finditer(b"[A-Za-z_.$][ -~]{3,}", blob):
        txt = m.group().decode("latin1")
        low = txt.lower()
        if any(k.lower() in low for k in keys):
            hits.append((s + m.start(), txt))
    print("hits=%d" % len(hits))
    for off, txt in hits[:400]:
        print("%#x %s" % (off, txt))


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2], sys.argv[3], *sys.argv[4:])
