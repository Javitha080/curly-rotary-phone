import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _xrefs as X

bin_path = sys.argv[1]
pattern = sys.argv[2].lower()

raw, segs, st = X.parse(pathlib.Path(bin_path))
syms = X.load_syms(raw, st)
print(f"symbols: {len(syms)}")
for a, n in syms:
    if pattern in n.lower():
        print(hex(a), n)
