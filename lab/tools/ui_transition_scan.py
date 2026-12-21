"""Exhaustive scan of every UI capture for setup-mode transition handling.

Every write channel to SetupDone is closed (7 channels, 129 extra service
names, 0 offered).  What remains is SpringBoard's own decision code: what it
does when an action arrives while buddy=YES.

ui-home.log, ui-home2.log and ui-swipe-3.log each cover real user gestures
(SwipeUp/AssistiveTouch/Home) while the buddy gate was up.  Rather than grep
for guessed keywords, this enumerates every distinct message from SpringBoard,
backboardd and Setup that touches the gate, the activation screen, or any
dismiss/finish/transition decision, and prints each shape once.

The target is a path SpringBoard already performs: a transition to something
other than Setup that survives buddy=YES.  Screen-lock proved one exists
(`com.apple.purplebuddy is no longer foreground`); this looks for others.

Evidence: lab/logs/ui-transition-scan.txt
"""
from __future__ import annotations

import pathlib
import re

LOGS = [
    "lab/logs/ui-home2.log",
    "lab/logs/ui-home.log",
    "lab/logs/ui-swipe-3.log",
    "lab/logs/ui-assist.log",
]

LINE = re.compile(
    r"^\s*(\d+)\s+(\d\d:\d\d:\d\d\.\d+)\s+\w{3}\s+\d+\s+\d\d:\d\d:\d\d\s+iPhone\s+"
    r"([A-Za-z0-9_.\-]+)(?:\(([^)]*)\))?\[(\d+)\]\s+<(\w+)>:\s?(.*)$"
)

# the gate, and every decision that could route around it
GATE = re.compile(
    r"(?i)buddy|setupComplete|SetupDone|setup mode|ActivationController|"
    r"Locked to Owner|it may take a few minutes|Buddy Activate|"
    r"setup is not complete|_appTransition|dismiss|FinishSetup|"
    r"didResign|willResign|Scene.*deactiv|fullscreenTransient|"
    r"SBSetup|CoverSheet|lockscreen.*content|home screen content|"
    r"not allowing|allowing a|bypass|escape|skipSetup|isActivated|"
    r"Activation State|following flow|controller.*present|present.*controller"
)

TARGET_PROCS = {"SpringBoard", "backboardd", "Setup", "assistivetouchd"}


def main() -> int:
    out = pathlib.Path("lab/logs/ui-transition-scan.txt")
    seen: set[str] = set()
    rows: list[tuple[str, str, str, str]] = []

    for fn in LOGS:
        p = pathlib.Path(fn)
        if not p.exists():
            continue
        for raw in p.open(encoding="utf-8", errors="replace"):
            if raw.startswith("#"):
                continue
            m = LINE.match(raw)
            if not m:
                continue
            _seq, ts, proc, subsys, _pid, _lvl, msg = m.groups()
            if proc not in TARGET_PROCS:
                continue
            if not GATE.search(msg):
                continue
            # collapse the repeated shapes so the distinct decisions stand out
            key = re.sub(r"\d+", "#", msg)[:140]
            if key in seen:
                continue
            seen.add(key)
            rows.append((fn.split("/")[-1], ts, proc, msg))

    with out.open("w", encoding="utf-8") as fh:
        fh.write(f"unique gate-relevant shapes: {len(rows)}\n\n")
        for fn, ts, proc, msg in rows:
            fh.write(f"{fn:<18} {ts} {proc:<16} {msg[:400]}\n")

    print(f"unique gate-relevant shapes: {len(rows)} -> {out}")

    # the specific question: did any capture show a transition AWAY from Setup
    # that was not screen-lock or an InCallService transient overlay?
    print("\n=== transitions away from Setup ===")
    for fn, ts, proc, msg in rows:
        if re.search(r"(?i)no longer foreground|deactivat|resign", msg):
            print(f"  {ts} {proc}: {msg[:300]}")

    print("\n=== dismissal / finish decisions ===")
    for fn, ts, proc, msg in rows:
        if re.search(r"(?i)dismiss|finish|allowing|bypass|skip", msg):
            print(f"  {ts} {proc}: {msg[:300]}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
