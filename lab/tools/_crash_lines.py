"""Print every captured syslog line around the mobileactivationd crash."""
import json
import pathlib
import sys

root = pathlib.Path(__file__).resolve().parents[1]
path = sorted((root / "logs").glob("ma-record-fuzz-*.jsonl"))[-1]
rows = []
for line in path.read_text(encoding="utf-8").splitlines():
    if line.strip():
        rows.append(json.loads(line))
print("file", path.name, "lines", len(rows))
keys = ("Terminating", "NSException", "NSInvalidArgument", "EXC_", "SIG", "Jetsam",
        "panic", "mobileactivationd[385]", "Saved type", "Forcing thread", "abort")
hits = [r for r in rows if any(k in r["line"] for k in keys)]
print("hits", len(hits))
for r in hits:
    print(r["line"][:400])
