import json, pathlib, sys
d = pathlib.Path(sys.argv[1])
data = json.load(open(d, encoding="utf-8"))
for r in data["rows"]:
    resp = (r.get("resp") or r.get("exc") or "").replace("\n", " ")
    print(f"{r['cmd']:<46} {resp[:170]}")
print("before:", data["before"], "after:", data["after"])
