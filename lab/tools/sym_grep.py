"""List Mach-O symbols whose name matches a regex.

usage: py sym_grep.py <binary> <regex> [--all]
"""
import re
import sys

sys.path.insert(0, "lab/tools")
from macho_tool import MachO  # noqa: E402


def main():
    m = MachO(sys.argv[1])
    pat = re.compile(sys.argv[2], re.I)
    rows = [(v, n) for (n, t, s, d, v) in m.symbols if v and pat.search(n)]
    rows.sort()
    for v, n in rows:
        print(f"{v:#012x} {n}")
    print(f"total {len(rows)} of {len(m.symbols)} symbols", file=sys.stderr)


if __name__ == "__main__":
    main()
