"""Print printable ASCII runs in a file range.

usage: py dump_strs.py <file> <hex_start> <hex_end> [minlen]
"""
import re
import sys

path = sys.argv[1]
start = int(sys.argv[2], 0)
end = int(sys.argv[3], 0)
minlen = int(sys.argv[4]) if len(sys.argv) > 4 else 4

d = open(path, "rb").read()[start:end]
for m in re.finditer(rb"[ -~]{%d,}" % minlen, d):
    print(f"{start + m.start():#08x}  {m.group().decode('ascii', 'replace')}")
