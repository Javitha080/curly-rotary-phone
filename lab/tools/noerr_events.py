import json, pathlib, collections

snap = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\snapshots\bypass-driver-20261208-182031.json")
j = json.loads(snap.read_text(encoding="utf-8", errors="replace"))

ev = j.get("events", [])
print("events:", len(ev))
# group by worker/kind
kinds = collections.Counter(e.get("kind") or e.get("worker") or "?" for e in ev)
print("kinds:", kinds)

# print every event whose result contains NO ERROR, and the ones around it
for i, e in enumerate(ev):
    s = json.dumps(e, ensure_ascii=False)
    if "NO ERROR" in s or "unknown command" in s:
        print("----", i)
        print(s[:900])

# cases_by_thread summary
cbt = j.get("cases_by_thread")
if cbt:
    print("\n== cases_by_thread keys ==", list(cbt.keys()) if isinstance(cbt, dict) else type(cbt))
    s = json.dumps(cbt, ensure_ascii=False)
    print(s[:3000])
