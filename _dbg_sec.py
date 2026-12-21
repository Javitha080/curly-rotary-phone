import pathlib, struct, sys
sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import b1_step8 as S

b = S.Bin(S.BINS["24"])
print("segments:")
for n, vm, vs, fo, fs in b.segs:
    print("  %-16s vm=%s vs=%x fo=%x fs=%x" % (n, hex(vm), vs, fo, fs))
print("sections (%d):" % len(b.sections))
for k, (a, s) in b.sections.items():
    print("  %-24s addr=%s size=%x" % (k, hex(a), s))
cl = b.sections.get("__objc_classlist")
print("classlist:", cl)
if cl:
    print("read8:", b.read(cl[0], 8).hex())
    print("va2off:", b.va2off(cl[0]))
