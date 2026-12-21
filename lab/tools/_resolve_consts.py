import sys, struct
sys.path.insert(0, 'lab/tools')
import macho_tool as M
m = M.MachO(r'lab\pulled\ipsw-24B156\mobileactivationd')
base = 0x100000000
def cfstr(a):
    b = m.read(a, 32)
    if not b: return None
    raw = struct.unpack_from('<Q', b, 16)[0]
    ln = struct.unpack_from('<Q', b, 24)[0]
    t = raw & 0x7FFFFFFFFFF
    for c in (base + t, t, (raw >> 43 & 0xFF << 56) | t):
        if m.vm_to_off(c) is None: continue
        s = m.read(c, ln if 0 < ln < 200 else 200)
        if s:
            z = s.split(b'\x00')[0]
            try: return repr(z.decode())
            except Exception: pass
    return f"??? raw={raw:#x}"
A = [0x1003edca8,0x1003eebe8,0x1003edea8,0x1003eec08,0x1003ee6e8,0x1003eec28,0x1003eec48,
     0x1003eec68,0x1003ede88,0x1003ee008,0x1003eec88,0x1003eeca8,0x1003eecc8,0x1003eece8,
     0x1003eed08,0x1003eed28,0x1003ed3e8,0x1003eed48,0x1003eed68,0x1003eed88,0x1003eeda8,
     0x1003eedc8,0x1003eede8,0x1003eee08,0x1003eee28,0x1003eee48,0x1003eee68,0x1003eebc8,0x1003eeba8]
for a in A:
    print(f"{a:#x}  {cfstr(a)}")
