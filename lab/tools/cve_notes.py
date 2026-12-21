"""Print CSAF vulnerability notes for selected CVE IDs."""
import json
import sys

j = json.load(open(sys.argv[1], encoding="utf-8"))
want = set(sys.argv[2:])
for v in j["vulnerabilities"]:
    if v.get("cve") in want:
        print(f"===== {v['cve']} | {v.get('title', '')}")
        for n in v.get("notes", []):
            print(f"  [{n.get('category')}] {n.get('title', '')}: {n.get('text', '')}")
        for r in v.get("references", []):
            if r.get("category") == "external":
                print(f"  ref: {r.get('url')}")
