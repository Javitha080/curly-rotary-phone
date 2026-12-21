import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _xrefs as X
import fixups as F

raw, segs, st = X.parse(pathlib.Path(F.BIN))
syms = X.load_syms(raw, st)
for a, n in syms:
    low = n.lower()
    if any(k in low for k in ("handle_", "store", "init_", "server", "dispatch", "command")):
        print(hex(a), n)
