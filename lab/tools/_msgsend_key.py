"""List objc_msgSend$ stubs for key selectors + their bl callers."""
from __future__ import annotations

import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import ma_xref as X  # noqa: E402

KEYS = ("unbrick", "migrat", "reactivat", "deactivate", "salvage", "recert",
        "handleactivationinfo")

stubs = [(a, n) for a, n in X.syms()
         if n.startswith("_objc_msgSend$") and any(k in n.lower() for k in KEYS)]
for a, n in stubs:
    print(f"STUB {a:#x} {n}")
    sites = X.callers(a)
    print(f"   callers: {len(sites)}")
    for s in sites[:12]:
        sa, sn = X.nearest(s)
        print(f"      {s:#x} in {sn}+{s - sa:#x}")
