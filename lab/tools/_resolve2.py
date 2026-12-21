import sys, struct
sys.path.insert(0, 'lab/tools')
import macho_tool as M
m = M.MachO(r'lab\pulled\ipsw-24B156\mobileactivationd')
base = 0x100000000
def cfstr_deref(p):
    raw = struct.unpack('<Q', m.read(p,8))[0]
    t = raw & 0x7FFFFFFFFFF
    return base + t
def cfderef(a):
    p = cfstr_deref(a)
    raw = struct.unpack('<Q', m.read(p,8))[0]
    ln = struct.unpack('<Q', m.read(p,24))[0]
    s = struct.unpack('<Q', m.read(p,16))[0] & 0x7FFFFFFFFFF
    return m.read(base+s, ln).decode()
print("prefs key global 0x1003d1850 ->", cfderef(0x1003d1850))
print("0x1003eee88 ->", end=" ")
p = cfstr_deref(0x1003eee88); raw=struct.unpack('<Q',m.read(p,16))[0]; ln=struct.unpack('<Q',m.read(p,24))[0]
print(repr(m.read(base+(raw&0x7FFFFFFFFFF), ln).decode()))
print("--- getters ---")
for a in range(0x1002ec448, 0x1002ec500, 8):
    ins = m.read(a, 8)
    w = struct.unpack('<II', ins)
    print(f"{a:#x}  {ins.hex()}  ", end="")
    # ldrb w0,[x0,#imm]  = 0x3940_0000 | (imm12<<10) | (0<<5) | 0
    if (w[0] & 0xFFC00000) == 0x39400000:
        print(f"ldrb w0,[x0,#{(w[0]>>10)&0xFFF:#x}]")
    else:
        print(ins.hex())
