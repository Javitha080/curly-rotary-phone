"""Locate lockdownd's SetProhibitedError denylist and decode its check.

The SetValue denylist is the last open write gate: SetupDone and
SetupFinishedAllSteps return SetProhibitedError on the lowercase
com.apple.purplebuddy domain while every other key lands.  Static job:
find the error string, its xrefs, and the comparison that raises it --
to learn the exact denied set and whether the check has a hole
(domain variant, key normalization, value-type branch).

Read-only against the pulled binary.
"""
from __future__ import annotations

import pathlib
import re

LOCKDOWN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\lockdownd"
)

raw = LOCKDOWN.read_bytes()

for pat in (b"SetProhibited", b"Prohibited", b"SetValue", b"Domain",
            b"Buddy has not completed", b"SetupDone"):
    hits = [m.start() for m in re.finditer(re.escape(pat), raw)]
    print(f"{pat.decode()!r}: {len(hits)} hits")
    for off in hits[:14]:
        s = max(0, off - 90)
        e = min(len(raw), off + 140)
        frag = "".join(chr(c) if 32 <= c < 127 else "." for c in raw[s:e])
        print(f"   +0x{off:06x} {frag}")
    print()
