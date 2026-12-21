"""Search the fuzz syslog for the daemon pid and crash-report bookkeeping."""
import json
import pathlib

root = pathlib.Path(__file__).resolve().parents[1]
path = sorted((root / "logs").glob("ma-record-fuzz-*.jsonl"))[-1]
rows = [json.loads(x) for x in path.read_text(encoding="utf-8").splitlines() if x.strip()]
needles = ("385", ".ips", "DiagnosticReports", "Saved type", "ReportCrash", "osanalytics",
           "Terminating", "Forcing thread", "Jetsam", "watchdog")
for r in rows:
    if any(n in r["line"] for n in needles):
        print(r["line"][:500])
