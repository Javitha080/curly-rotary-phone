#!/usr/bin/env python3
"""Search a binary for literal byte patterns and print ASCII context."""
import re
import sys


def main(path, *terms):
    d = open(path, "rb").read()
    print("file=%s size=%d" % (path, len(d)))
    for t in terms:
        pat = t.encode()
        idx = [m.start() for m in re.finditer(re.escape(pat), d)]
        print("== %s hits=%d" % (t, len(idx)))
        for o in idx[:25]:
            s = d[max(0, o - 60):o + 120]
            print("  %#x %s" % (o, "".join(chr(c) if 32 <= c < 127 else "." for c in s)))


if __name__ == "__main__":
    main(sys.argv[1], *sys.argv[2:])
