#!/usr/bin/env python3
"""List 27.3 CVEs whose Apple Impact text marks a non-app attacker position
(remote / proximity / USB / web). Output -> stdout."""
import json
from pathlib import Path

WANT = (
    "A remote", "An attacker in", "An attacker on", "A malicious USB",
    "A malicious website", "Maliciously crafted web", "An attacker may",
    "An attacker that",
)

def main():
    d = json.loads(Path("cve/raw/ios-27.3-150141.json").read_text(encoding="utf-8"))
    for x in d["vulnerabilities"]:
        imp = next((n["text"] for n in x["notes"] if n.get("category") == "summary"), "?")
        if imp.startswith(WANT):
            print(f"{x['cve']} | {x['title']} | {' '.join(imp.split())}")

if __name__ == "__main__":
    main()
