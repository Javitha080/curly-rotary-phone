import sys
sys.path.insert(0, "lab/tools")
import rp_len_scan as R

path = sys.argv[1]
needle = sys.argv[2]
d, secs, m, stubs = R.build_stub_maps(path)
targets = {a for a, n in stubs.items() if needle in n}
for t in sorted(targets):
    print("stub", hex(t), stubs[t])
sites = R.scan_text(path, targets)
fs = R.function_starts(path)
import bisect
for pc, tgt in sites:
    i = bisect.bisect_right(fs, pc) - 1
    print(f"call {pc:#x} -> {tgt:#x}  in {fs[i]:#x} (+0x{pc-fs[i]:x}) next={fs[i+1]:#x}")
