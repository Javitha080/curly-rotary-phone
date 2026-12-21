import json

p = r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\snapshots\rsd-info-20261208-182959.json"
d = json.load(open(p, encoding="utf-8"))
s = d["Services"]
for k, v in s.items():
    kl = k.lower()
    if "springboard" in kl or "axaudit" in kl or "installation" in kl or "house_arrest" in kl or "file_relay" in kl or "webinspector" in kl:
        print(k)
        print("   ", json.dumps(v))
