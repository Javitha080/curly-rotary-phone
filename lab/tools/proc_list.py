"""Extract unique process names from the apps-at-Hello syslog capture.
Answers: which daemons/apps actually run at Hello (rapportd? mDNSResponder?
bluetoothd? SpringBoard?) = which CVEs are even reachable.
"""
import re, glob, collections, os

LOGDIR = r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
files = sorted(glob.glob(os.path.join(LOGDIR, "apps-at-hello-*.log")))
if not files:
    raise SystemExit("no apps-at-hello log found")
path = files[-1]
procs = collections.Counter()
total = 0
pat = re.compile(r"([A-Za-z0-9_\-\.]+)\[\d+[:\]]")
for line in open(path, encoding="utf-8", errors="replace"):
    total += 1
    m = pat.search(line)
    if m:
        procs[m.group(1)] += 1
print(f"log: {path}")
print(f"lines: {total}  unique-processes: {len(procs)}")
for name, n in procs.most_common():
    print(f"{n:6d}  {name}")
