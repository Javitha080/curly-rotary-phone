"""Read gate120-out.txt: print section headers + all STORE/write lines."""
import io
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
p = r"lab\logs\gate120-out.txt"
ls = [l.rstrip() for l in io.open(p, encoding="utf-8", errors="replace")]
print("total lines: %d" % len(ls))
for l in ls:
    if l.startswith("[") or "STORE" in l or "WRITE" in l:
        print(l)
