import json, pathlib
p = pathlib.Path("lab/device-info.json")
print("exists:", p.exists(), "size:", p.stat().st_size if p.exists() else 0)
if p.exists():
    d = json.loads(p.read_text(encoding="utf-8"))
    def walk(o, prefix=""):
        if isinstance(o, dict):
            for k, v in o.items():
                if isinstance(v, (dict, list)):
                    print(f"{prefix}{k}: <{type(v).__name__}>")
                    if prefix.count(".") < 2:
                        walk(v, prefix + k + ".")
                else:
                    s = str(v)
                    print(f"{prefix}{k}: {s[:80]}")
    walk(d)
