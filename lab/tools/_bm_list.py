import plistlib
import pathlib

p = pathlib.Path(r"C:\3uTools\iPhone13,2,iPhone13,3_27.2.1_24B156_Restore\BuildManifest.plist")
d = plistlib.loads(p.read_bytes())
ident = d["BuildIdentities"][0]
print("DeviceClass", ident["Info"].get("DeviceClass"))
for k, v in sorted(ident.get("Manifest", {}).items()):
    fi = v.get("Info", {}) if isinstance(v, dict) else {}
    path = fi.get("Path", "")
    if path:
        print(f"{k:<34} {path}")
