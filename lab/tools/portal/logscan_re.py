#!/usr/bin/env python3
"""Regex scan of text/JSONL logs: print up to N matching lines per file.

Usage: logscan_re.py <regex> <limit-per-file> <file> [file...]
"""
import io
import re
import sys


def main():
    rx = re.compile("|".join("(?:%s)" % a for a in sys.argv[1].split(";")))
    limit = int(sys.argv[2])
    for f in sys.argv[3:]:
        n = 0
        try:
            with io.open(f, "r", encoding="utf-8", errors="ignore") as fh:
                for line in fh:
                    if rx.search(line):
                        print("%s: %s" % (f, line.rstrip()[:400]))
                        n += 1
                        if n >= limit:
                            break
        except Exception as e:
            print("ERR %s %s" % (f, e))
        print("== %s matches_shown=%d" % (f, n))


if __name__ == "__main__":
    main()
