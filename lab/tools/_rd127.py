import io
import sys
sys.stdout.reconfigure(encoding="utf-8", errors="replace")
p = sys.argv[1] if len(sys.argv) > 1 else r"lab\logs\gate127-out.txt"
a = int(sys.argv[2]) if len(sys.argv) > 2 else 0
b = int(sys.argv[3]) if len(sys.argv) > 3 else 150
lines = io.open(p, encoding="utf-8", errors="replace").read().splitlines()
print("%d lines total" % len(lines))
for i, l in enumerate(lines[a:b], start=a + 1):
    print("%d: %s" % (i, l))
