"""Print addresses + direct bl callers for key mobileactivationd symbols."""
from __future__ import annotations

import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import ma_xref as X  # noqa: E402

WANT = [
    "_bridge_init_server",
    "_handle_unbrick",
    "unbrickDeviceWithCompletionBlock:",
    "_dealwith_activation",
    "_handle_deactivate",
    "_performMigration",
    "_bridge_call",
    "_bridge_call_and_response_internal",
    "_handle_activate",
    "_load_and_validate_activation_record",
]


def main() -> int:
    symbols = {name: addr for addr, name in X.syms()}
    addrs = {}
    for w in WANT:
        hit = [(n, a) for n, a in symbols.items() if w in n]
        for n, a in hit[:6]:
            print(f"SYM {n} = {a:#x}")
            addrs[n] = a
    print()
    # callers for the primary targets
    for w in ("_bridge_init_server", "_handle_unbrick",
              "unbrickDeviceWithCompletionBlock:", "_dealwith_activation",
              "_handle_deactivate"):
        match = [(n, a) for n, a in addrs.items() if w in n]
        if not match:
            print(f"?? no symbol for {w}")
            continue
        for n, a in match[:3]:
            sites = X.callers(a)
            print(f"CALLERS of {n} ({a:#x}): {len(sites)}")
            for s in sites[:20]:
                sa, sn = X.nearest(s)
                print(f"   {s:#x}  in {sn}+{s-sa:#x}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
