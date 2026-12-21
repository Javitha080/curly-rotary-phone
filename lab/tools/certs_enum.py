"""A: bind ordinal names #400..#415 from chained fixups (stride-4 import parse).
B: scan _verify_activation_record_certificates 0x100324014..0x100325068 for
   w19/x19 immediate writes, cset, rets, and named calls."""
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000

# --- A: re-parse fixups imports (stride 4) ---
# find LC_DYLD_CHAINED_FIXUPS
off = 0
imports_off = imports_count = symbols_off = 0
# use macholib-free manual parse: header
ncmds = struct.unpack_from('<I', data, 16)[0]
p = 32
for _ in range(ncmds):
    cmd, cmdsize = struct.unpack_from('<II', data, p)
    if cmd == 0x80000034:  # LC_DYLD_CHAINED_FIXUPS
        imports_off = struct.unpack_from('<I', data, p + 8)[0]
        imports_count = struct.unpack_from('<I', data, p + 12)[0]
        symbols_off = struct.unpack_from('<I', data, p + 16)[0]
        break
    p += cmdsize

# symbol pool: strings start at symbols_off (file offset)
def sym_name(idx):
    # idx = ordinal; entry stride 4: (v>>9)&0x7FFF = name_off
    e = imports_off + idx * 4
    v = struct.unpack_from('<I', data, e)[0]
    name_off = (v >> 9) & 0x7FFF
    fo = symbols_off + name_off
    end = data.index(b'\x00', fo)
    return data[fo:end].decode('utf-8', 'replace')

print('=== bind ordinals 400..415 ===')
for i in range(400, 416):
    try:
        print(f'  #{i}: {sym_name(i)}')
    except Exception as e:
        print(f'  #{i}: ERR {e}')

# --- B: verify_certificates scan ---
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

START, END = 0x100324014, 0x100325068
o = m.vm_to_off(START)
print('\n=== verify_certificates: w19/x19 writes, rets, named calls ===')
for off in range(0, END - START, 4):
    va = START + off
    w = struct.unpack_from('<I', data, o + off)[0]
    # movz w19, #imm : sf=0 hw=0 opcode 100101 -> 0x52800000 | (19<<5)
    if (w & 0xFFE003FF) == 0x52800013:  # movz w19, #imm16
        imm = (w >> 5) & 0xFFFF
        print(f'  {va:#x}: mov w19, #{imm}')
    if (w & 0xFFE003FF) == 0xD2800013:  # movz x19, #imm16
        imm = (w >> 5) & 0xFFFF
        print(f'  {va:#x}: mov x19, #{imm}')
    # cset w19: 0x1A9F07F3 (w19) / 0x9A9F07F3 (x19)
    if (w & 0xFFFFFC1F) in (0x1A9F07F3, 0x9A9F07F3):
        print(f'  {va:#x}: cset w19/x19')
    # mov w19, wN (register): orr w19, wzr, wN -> 0x2A0003F3
    if (w & 0xFFE0FFE0) == 0x2A0003F3:
        rm = (w >> 16) & 0x1F
        print(f'  {va:#x}: mov w19, w{rm}')
    if (w & 0xFFE0FFE0) == 0xAA0003F3:
        rm = (w >> 16) & 0x1F
        print(f'  {va:#x}: mov x19, x{rm}')
    if w == 0xD65F03C5:
        print(f'  {va:#x}: ret')
    # bl
    if (w & 0xFC000000) == 0x94000000:
        imm26 = w & 0x3FFFFFF
        if imm26 & 0x2000000:
            imm26 -= 0x4000000
        tgt = va + imm26 * 4
        nm = stub(tgt)
        if nm and not nm.startswith(('_objc_retain', '_objc_release', '_objc_autorelease')):
            print(f'  {va:#x}: bl {nm}')
