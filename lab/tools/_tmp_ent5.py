import pathlib, struct, sys
sys.path.insert(0, r"lab\tools")
import macho_tool as M
BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd")
m = M.MachO(str(BIN)); data = m.data; TEXT = 0x100000000
def qword(va): return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]
def dec(v): return (v & 0xFFFFFFFF) | TEXT
def real_start(needle):
    i = data.find(needle)
    if i == -1: return None, None
    s = data.rfind(b"\x00", 0, i) + 1
    end = data.index(b"\x00", i)
    return TEXT + s, data[s:end].decode("utf-8", "replace")
for nd in (b"entitlements_for_pid", b"entitlements are now being tested", b"entitlements."):
    va, full = real_start(nd)
    print(f"needle {nd!r} -> start {va:#x} full={full!r}")
    # pointer qwords
    for v in range(0x1000A0000, 0x1000E0000, 8):
        try: q = qword(v)
        except Exception: continue
        if q == va: print(f"   ptr slot [{v:#x}]")
        try:
            if dec(qword(v+16)) == va and 0 < qword(v+24) < 400:
                print(f"   cfstring struct {v:#x}")
        except Exception: pass
