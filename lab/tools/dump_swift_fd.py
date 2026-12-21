import sys, struct, re
sys.path.insert(0, "lab/tools")
import fastdis

path = sys.argv[1]
base = int(sys.argv[2], 16)
n = int(sys.argv[3], 0) if len(sys.argv) > 3 else 0x120
d, secs = fastdis.sections(path)

def read_at(va, ln):
    for s in secs:
        if s.addr <= va and va + ln <= s.addr + s.size:
            o = s.offset + (va - s.addr)
            return d[o:o + ln]
    return None

def secname(va):
    for s in secs:
        if s.addr <= va < s.addr + s.size:
            return s.name if hasattr(s, "name") else s.segname + "," + s.sectname
    return "?"

blob = read_at(base, n)
for i in range(0, len(blob), 16):
    chunk = blob[i:i + 16]
    hx = " ".join(f"{b:02x}" for b in chunk)
    asc = "".join(chr(b) if 32 <= b < 127 else "." for b in chunk)
    print(f"{base+i:#012x}  {hx:<47}  {asc}")

print("--- search in section around")
sec = None
for s in secs:
    if s.addr <= base < s.addr + s.size:
        sec = s
        break
print("section:", sec.segname if hasattr(sec, "segname") else sec, sec.sectname if hasattr(sec, "sectname") else "", hex(sec.addr), hex(sec.size))
chunk = d[sec.offset:sec.offset + sec.size]
for kw in (b"deviceName", b"identifier", b"deviceIRKData", b"devicePublicKey", b"edPK", b"pairing", b"rpIdentity", b"uuid"):
    for m in re.finditer(re.escape(kw), chunk):
        va = sec.addr + m.start()
        print(f"  {kw.decode()} @ {va:#x}")
