"""Inspect the record-fuzz evidence: per-case errors and any crash lines."""
import json
import pathlib
import sys

root = pathlib.Path(__file__).resolve().parents[1]
path = sorted((root / "snapshots").glob("ma-record-fuzz-*.json"))[-1]
data = json.loads(path.read_text(encoding="utf-8"))
print("file", path.name, "boot", data.get("boot"), "->", data.get("boot_after"))
print("warmup", data.get("warmup"))
print("state_after", data.get("state_after"))
for row in data.get("cases", []):
    print(f"{row['label']:<20} {str(row.get('innermost'))[:80]:<80} alive={row.get('alive')}")
    for line in row.get("crash_lines", [])[:4]:
        print("    CRASH:", line[:220])
    for line in row.get("daemon_logs", [])[:2]:
        if "Terminating" in line or "Saved type" in line:
            print("    LOG:", line[:220])
