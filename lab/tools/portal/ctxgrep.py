#!/usr/bin/env python3
"""Scan a binary for a bytes regex (latin1 text arg) and print unique context windows.

Usage: ctxgrep.py <file> <regex> [max_hits] [ctx_bytes]
"""
import re
import sys


def main():
    path, pat = sys.argv[1], sys.argv[2]
    limit = int(sys.argv[3]) if len(sys.argv) > 3 else 20
    ctx = int(sys.argv[4]) if len(sys.argv) > 4 else 80
    data = open(path, "rb").read()
    rx = re.compile(pat.encode("latin1"))
    shown = 0
    last_end = -10 ** 9
    for m in rx.finditer(data):
        if m.start() - last_end < ctx:
            continue
        s = data[max(0, m.start() - ctx):m.end() + ctx]
        txt = "".join(chr(c) if 32 <= c < 127 else "." for c in s)
        print("%#x %s" % (m.start(), txt))
        last_end = m.end()
        shown += 1
        if shown >= limit:
            break
    print("shown=%d" % shown)


if __name__ == "__main__":
    main()
