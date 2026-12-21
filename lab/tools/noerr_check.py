"""C: which OPTIONS_CASES returned NO ERROR / what were the deepest results
in the 12/8 bypass-driver snapshot + jsonl."""
import json, pathlib, collections

snap = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\snapshots\bypass-driver-20261208-182031.json")
j = json.loads(snap.read_text(encoding="utf-8", errors="replace"))
print("top keys:", list(j.keys())[:20])

def walk(o, path=""):
    if isinstance(o, dict):
        for k, v in o.items():
            yield from walk(v, f"{path}.{k}")
    elif isinstance(o, list):
        for i, v in enumerate(o):
            yield from walk(v, f"{path}[{i}]")
    else:
        yield path, o

# find rows mentioning NO ERROR or options labels
if "rows" in j:
    rows = j["rows"]
else:
    rows = j

hits = []
if isinstance(rows, list):
    for r in rows:
        s = json.dumps(r)
        if "NO ERROR" in s or '"options"' in s or "options" in str(r.get("kind", "")):
            hits.append(r)
print("candidate rows:", len(hits))
for r in hits[:60]:
    print(json.dumps(r, ensure_ascii=False)[:400])

# fallback: scan whole file text for NO ERROR context
if not hits:
    txt = snap.read_text(encoding="utf-8", errors="replace")
    idx = 0
    n = 0
    while n < 20:
        i = txt.find("NO ERROR", idx)
        if i < 0: break
        print("...", txt[max(0,i-300):i+120].replace("\n", " "))
        idx = i + 1; n += 1
