import sys, struct
sys.path.insert(0,'lab/tools')
import macho_tool as M
m = M.MachO(r'lab\pulled\ipsw-24B156\mobileactivationd')
def prologue_before(a, limit=0x3000):
    for x in range(a, a-limit, -4):
        b = m.read(x,4)
        if b == b"\x7f\x23\x03\xd5":
            return x
    return None
for a in (0x100329508,0x10032b8d0,0x10032c620,0x1002f7660,0x1003028c0,0x1002e4710):
    p = prologue_before(a)
    print(hex(a),'-> prologue', hex(p) if p else None, 'size~', hex(a-p) if p else '')
