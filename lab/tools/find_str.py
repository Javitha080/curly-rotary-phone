"""Print NUL-terminated strings containing a byte pattern, with file offsets."""
import re
import sys

path, pat = sys.argv[1], sys.argv[2].encode()
d = open(path, "rb").read()
hits = 0
for m in re.finditer(re.escape(pat), d):
    start = d.rfind(b"\0", 0, m.start()) + 1
    end = d.find(b"\0", m.start())
    s = d[start:end]
    print(f"{m.start():#08x} (str @ {start:#08x}) {s[:220]!r}")
    hits += 1
    if hits >= 40:
        print("... capped at 40")
        break
if hits == 0:
    print("no hits")
