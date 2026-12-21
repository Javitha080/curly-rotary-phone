import sys, bisect
sys.path.insert(0, "lab/tools")
import rp_len_scan as R

path = sys.argv[1]
fs = R.function_starts(path)
for a in sys.argv[2:]:
    va = int(a, 16)
    i = bisect.bisect_right(fs, va) - 1
    print(f"{va:#x} in func {fs[i]:#x}..{(fs[i+1] if i+1<len(fs) else 0):#x} (+{va-fs[i]:#x})")
