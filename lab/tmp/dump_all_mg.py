import zipfile, plistlib
with zipfile.ZipFile("lab/payloads/r1nderpest-26.1/fixedfile") as z:
    pl = plistlib.loads(z.read("Caches/com.apple.MobileGestalt.plist"))
extra = pl["CacheExtra"]
print(f"total keys: {len(extra)}")
print("\n--- all scalar strings ---")
for k in sorted(extra):
    v = extra[k]
    if isinstance(v, str):
        print(f"  {k} = {v!r}")
print("\n--- lists ---")
for k in sorted(extra):
    v = extra[k]
    if isinstance(v, list):
        print(f"  {k} = {v}")
print("\n--- ints/floats ---")
for k in sorted(extra):
    v = extra[k]
    if isinstance(v, (int, float)) and not isinstance(v, bool):
        print(f"  {k} = {v}")
print("\n--- binary blobs (len) ---")
for k in sorted(extra):
    v = extra[k]
    if isinstance(v, (bytes, bytearray)):
        print(f"  {k} = {len(v)} B  {v[:24].hex()}")
print("\n--- dicts ---")
for k in sorted(extra):
    v = extra[k]
    if isinstance(v, dict):
        print(f"  {k} = {v}")
