#!/usr/bin/env python3
"""Stream text/log files and print first N lines matching any term."""
import io
import sys


def main():
    terms = sys.argv[1].split(";")
    limit = int(sys.argv[2])
    files = sys.argv[3:]
    for f in files:
        n = 0
        try:
            with io.open(f, "r", encoding="utf-8", errors="ignore") as fh:
                for line in fh:
                    if any(t in line for t in terms):
                        print("%s: %s" % (f, line.rstrip()[:400]))
                        n += 1
                        if n >= limit:
                            break
        except Exception as e:
            print("ERR %s %s" % (f, e))
        print("== %s matches_shown=%d" % (f, n))


if __name__ == "__main__":
    main()
