import zipfile, plistlib, pathlib

def load(p):
    with zipfile.ZipFile(p) as z:
        return plistlib.loads(z.read("Caches/com.apple.MobileGestalt.plist"))

a = load("lab/payloads/r1nderpest-26.1/fixedfile")       # sn=LABPROBE0001
b = load("lab/payloads/r1nderpest-26.1-alt/fixedfile")   # sn=ZZTEST9999
print("CacheUUID a:", a.get("CacheUUID"))
print("CacheUUID b:", b.get("CacheUUID"))
print("CacheVersion a/b:", a.get("CacheVersion"), b.get("CacheVersion"))
print("CacheData len a/b:", len(a.get("CacheData",b"")), len(b.get("CacheData",b"")), "equal:", a.get("CacheData")==b.get("CacheData"))
ea, eb = a.get("CacheExtra",{}), b.get("CacheExtra",{})
print("CacheExtra counts:", len(ea), len(eb))
print("\n--- keys only in one ---")
print("only a:", sorted(set(ea)-set(eb)))
print("only b:", sorted(set(eb)-set(ea)))
print("\n--- differing values ---")
for k in sorted(set(ea)&set(eb)):
    if ea[k] != eb[k]:
        print(f"  {k}:\n    a={repr(ea[k])[:150]}\n    b={repr(eb[k])[:150]}")
print("\n--- search for probe serials / serial-ish values ---")
for label, e in (("a", ea), ("b", eb)):
    hits = [(k,v) for k,v in e.items() if isinstance(v,str) and ("LABPROBE" in v or "ZZTEST" in v or v=="D53gAP")]
    print(f"  {label}: {hits}")
