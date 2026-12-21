"""Summarize the relay crash syslog + the mobileactivationd parser corpus."""
import json
import pathlib

root = pathlib.Path(__file__).resolve().parents[1]

s = json.loads((root / "snapshots" / "syslog-crash-20261208-004913.json").read_text(encoding="utf-8"))
print("hits", s.get("hits"), "lines", s.get("lines"))
print("== terminating / exception lines")
for m in s.get("matches", []):
    line = m.get("line", "")
    if any(k in line for k in ("Terminating", "NSInvalidArgument", "SIGABRT",
                               "Forcing thread", "ReportCrash", "Saved type",
                               "osanalytics")):
        print(f"+{m['offset']:8.2f} {line}")

print("\n== ma parser cases")
p = json.loads((root / "snapshots" / "ma-parser-20261207-185846.json").read_text(encoding="utf-8"))
for r in p.get("rows", []):
    detail = " ".join(str(r.get("detail", "")).split())[:110]
    print(f"{str(r.get('case')):<30} {str(r.get('kind')):<11} {detail}")
