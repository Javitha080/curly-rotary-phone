import importlib.util as u
import sys

mods = ["capstone", "lief", "pymobiledevice3", "construct", "cryptography", "keystone"]
print("python:", sys.version.split()[0])
for m in mods:
    spec = u.find_spec(m)
    print(f"  {m:18} {bool(spec)}  {spec.origin if spec else ''}")
