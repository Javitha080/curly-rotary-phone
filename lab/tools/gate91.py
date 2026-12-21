"""gate91 -- decode site-C's state dispatch (0x1001a7f74).

K = ((0x2d6f7ea8 ^ 0x93b1c555) * 0x1b7287eb) & 0xffffffff   (w19 cancels)
index = ((ctx[0x10] - K) & 0xffffffff) ^ (nonzero ? 0x39 : 0)
slot = 0x1003e3fb0 + index*8   (ldr x0, [x12, w17, sxtw #3])

Enumerate ctx[0x10] = 0..0x400 (FSM state words are small) x t in {0,0x39},
decode slots via fixups.slot, collect unique targets; flag any in the
verify tree (0x1003446dc, 0x100348644, 0x10034a1d0, 0x1003469c4,
0x100346d5c, 0x100344e6c, 0x10034a3f4/0x10034a67c fns, wrapper 0x10034841c).

Evidence: lab/logs/gate91-out.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import fixups  # noqa: E402
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)
m = M.MachO(str(BIN))
data = m.data
L: list[str] = []

TABLE = 0x1003E3FB0
M0 = 0x2D6F7EA8
K = ((M0 ^ 0x93B1C555) * 0x1B7287EB) & 0xFFFFFFFF
L.append(f"[1] K = {hex(K)}")

TREE = {0x1003446DC: "digest+DER", 0x100348644: "hash-picker",
        0x10034A1D0: "verify-upper", 0x1003469C4: "verify-mid",
        0x100346D5C: "verify-mid2", 0x100344E6C: "digest-caller",
        0x10034841C: "wrapper", 0x1003486D4: "hash-picker2",
        0x100344DA0: "digest-inner", 0x100342314: "ccec-helper",
        0x100342038: "rsa-helper"}

targets: dict[int, list[tuple[int, int]]] = {}
for v in range(0, 0x401):
    for t in (0, 0x39):
        idx = ((v - K) & 0xFFFFFFFF) ^ t
        if idx > 0x1000:  # sxtw #3 of w17 -- sign-extended! handle below
            pass
        # w17 is 32-bit; sxtw sign-extends: idx treated as signed 32-bit
        sv = idx if idx < 0x80000000 else idx - 0x100000000
        slot = TABLE + sv * 8
        o = m.vm_to_off(slot)
        if o is None:
            continue
        r = fixups.slot(slot)
        if isinstance(r, tuple) and len(r) >= 2 and isinstance(r[1], int):
            tgt = r[1]
            targets.setdefault(tgt, []).append((v, t))

L.append(f"[2] unique reachable targets for state 0..0x400: {len(targets)}")
for tgt in sorted(targets):
    tag = TREE.get(tgt, "")
    states = targets[tgt]
    L.append(f"      {hex(tgt)} {tag}  <- {len(states)} states e.g. "
             f"{[(hex(a), hex(b)) for a, b in states[:3]]}")

# also enumerate the FULL table range for small indices (state-independent)
L.append("[3] targets for idx 0..0x400 (any):")
for idx in range(0, 0x400):
    slot = TABLE + idx * 8
    r = fixups.slot(slot)
    if isinstance(r, tuple) and len(r) >= 2 and isinstance(r[1], int) \
            and r[1] in TREE:
        L.append(f"      idx={hex(idx)} -> {hex(r[1])} {TREE[r[1]]}")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate91-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:300])
