"""Search captured syslogs for activation/postponement/ActivationLock lines."""
import json
import pathlib
import sys

root = pathlib.Path(__file__).resolve().parents[1]
paths = [pathlib.Path(p) for p in sys.argv[1:]] or [
    root / "lab" / "logs" / "syslog-20261207-185707.jsonl",
    root / "lab" / "logs" / "activation-watch-20261208-010537.jsonl",
]
needles = ("Postponement", "ActivationLock", "Activation Lock", "activation lock",
           "Locked to Owner", "locked to owner", "buddy", "Buddy", "ActivationState")
for path in paths:
    if not path.exists():
        print(f"{path.name}: missing")
        continue
    hits = 0
    shown = 0
    with path.open(encoding="utf-8") as fh:
        for line in fh:
            try:
                text = json.loads(line).get("line", "")
            except json.JSONDecodeError:
                text = line
            if any(n in text for n in needles):
                hits += 1
                if "dasd" in text or "Requires Buddy Complete" in text:
                    continue
                if shown < 25:
                    print(f"{path.name}: {text.strip()[:240]}")
                    shown += 1
    print(f"{path.name}: hits={hits} shown={shown}")
