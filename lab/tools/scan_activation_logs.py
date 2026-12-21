"""Scan syslog JSONL captures for activation/RemoteUI markers (line streaming)."""
import sys

TOKENS = [
    "albert.apple.com", "FMIPLockChallenge", "RemoteUI", "BuddyActivation",
    "activation.apple.com", "FindMyActivation", "ActivationLock",
    "buddyRestoreState", "purplebuddy",
]

for path in sys.argv[1:]:
    print(f"== {path}")
    hits = 0
    with open(path, "r", encoding="utf-8", errors="replace") as fh:
        for n, line in enumerate(fh, 1):
            low = line.lower()
            if not any(t.lower() in low for t in TOKENS):
                continue
            print(f"{n}: {line.strip()[:400]}")
            hits += 1
            if hits >= 40:
                break
    print(f"-- {hits} hits")
