#!/usr/bin/env python3
"""Inspect the __LINKEDIT region of the kernelcache and count symbol-like names."""
import re
import sys


def main(path, off, length):
    d = open(path, "rb").read()
    s = int(off, 0)
    blob = d[s:s + int(length, 0)]
    names = []
    for m in re.finditer(rb"_[A-Za-z0-9_.$]{3,}", blob):
        names.append((s + m.start(), m.group().decode("latin1")))
    print("total underscore names=%d" % len(names))
    for key in ["pmap_cs", "pmap_allow", "allow_invalid", "invalid_internal", "oop", "sptm", "ppl"]:
        hits = [n for _, n in names if key in n.lower()]
        print("%s=%d %s" % (key, len(hits), hits[:12]))
    # duplicates?
    uniq = set(n for _, n in names)
    print("unique=%d" % len(uniq))


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2], sys.argv[3])
