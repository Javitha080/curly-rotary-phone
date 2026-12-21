"""ASCII string-set diff between two binaries. Read-only."""
import re
import sys

old, new = sys.argv[1], sys.argv[2]
minlen = int(sys.argv[3]) if len(sys.argv) > 3 else 6

a = open(old, "rb").read()
b = open(new, "rb").read()


def strs(d):
    out = {}
    for m in re.finditer(rb"[ -~]{%d,}" % minlen, d):
        out.setdefault(m.group().decode("ascii", "replace"), m.start())
    return out


sa, sb = strs(a), strs(b)
only_b = sorted(set(sb) - set(sa), key=lambda s: sb[s])
only_a = sorted(set(sa) - set(sb), key=lambda s: sa[s])
print(f"old {len(sa)} strings, new {len(sb)} strings; new-only {len(only_b)}, old-only {len(only_a)}")

for s in only_b:
    print(f"  + {sb[s]:#08x} {s[:200]}")
