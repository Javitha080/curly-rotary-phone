"""Summarize remote-reachable CVEs from a CSAF advisory.

usage: py cve_remote.py <csaf.json> [--all]
"""
import json
import re
import sys
from collections import Counter

j = json.load(open(sys.argv[1], encoding="utf-8"))
show_all = "--all" in sys.argv

NET = re.compile(r"remote|local network|wi-?fi|bluetooth|nearby|wireless|network", re.I)
WORDS = ("remote", "local network", "WI-FI", "BLUETOOTH", "KERNEL", "MDNSRESPONDER", "RAPPORT")

titles = Counter()
rows = []
for v in j["vulnerabilities"]:
    t = v.get("title", "")
    titles[t] += 1
    text = " ".join(n.get("text", "") for n in v.get("notes", []))
    hit = NET.search(text) or t.upper() in WORDS
    if hit or show_all:
        rows.append((v.get("cve", "?"), t, text.strip(), v.get("remediations", [])))

print(f"total vulnerabilities: {len(j['vulnerabilities'])}")
print("titles:", ", ".join(f"{k}={v}" for k, v in titles.most_common(20)))
print()
for cve, t, text, rem in rows:
    print(f"===== {cve} | {t}")
    print(f"  {text[:600]}")
