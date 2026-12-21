import json, pathlib
d = json.loads(pathlib.Path("lab/device-info.json").read_text(encoding="utf-8"))
want = ["SerialNumber","RegionInfo","ModelNumber","ProductType","UniqueDeviceID","ProductVersion","BuildVersion","EthernetAddress","BluetoothAddress","DieID","HardwareModel","ProductName"]
for k in want:
    v = d.get(k)
    s = repr(v)
    print(f"{k:18} = {s[:90]}")
