"""(1) Decode mad 0x10033b200 thunk + callers 0x10034c1d8/0x10034c22c context;
(2) parse LC_SYMTAB for names at/near 0x10033b200/0x10033b21c/0x10033b730;
(3) decode lockdownd 0x100028634 (override gate) + 0x100094678 (pref read);
(4) search mad CFConstantStrings for hactivate-related keys."""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

MAD = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
LD = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd'
BINDS = r'C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\mad_binds.txt'

md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

def load(path):
    with open(path, 'rb') as f:
        return f.read()

def parse_symtab(data):
    """Return (syms, strtab) where syms = sorted list of (va, name)."""
    ncmds = struct.unpack_from('<I', data, 16)[0]
    off = 32
    symoff = nsyms = stroff = strsize = None
    for _ in range(ncmds):
        cmd, cmdsz = struct.unpack_from('<II', data, off)
        if cmd == 0x2:  # LC_SYMTAB
            symoff, nsyms, stroff, strsize = struct.unpack_from('<IIII', data, off+8)
        off += cmdsz
    if symoff is None:
        return [], b''
    syms = []
    for i in range(nsyms):
        so = symoff + i * 16
        n_strx, n_type, n_sect, n_desc, n_value = struct.unpack_from('<IBBhQ', data, so)
        if n_value == 0:
            continue
        # find name
        end = data.find(b'\x00', stroff + n_strx)
        name = data[stroff + n_strx:end].decode('utf-8', 'replace')
        syms.append((n_value, name, n_type))
    syms.sort()
    return syms

def sym_at(syms, va):
    """Symbol exactly at va, or the nearest preceding (with distance)."""
    best = None
    for v, n, t in syms:
        if v == va:
            return (v, n, 0)
        if v < va:
            best = (v, n, va - v)
        else:
            break
    return best

def disasm_range(data, base_va, fileoff_of_va, n_bytes, title):
    print(f'\n=== {title} ({hex(base_va)}) ===')
    fo = base_va - 0x100000000
    for insn in md.disasm(data[fo:fo+n_bytes], base_va):
        extra = ''
        if insn.mnemonic in ('bl', 'b') and insn.op_str.startswith('#'):
            extra = f'  ; -> {insn.op_str[1:]}'
        print(f'  {hex(insn.address)}: {insn.mnemonic:8s} {insn.op_str}{extra}')

def adrp_add_target(data, va, window=6):
    """Resolve adrp+add at va -> target VA (or None)."""
    fo = va - 0x100000000
    w = struct.unpack_from('<I', data, fo)[0]
    if (w >> 24) & 0x1F != 0x10 or (w & 0x80000000) == 0:
        return None
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    page = (va & ~0xFFF) + (imm << 12)
    rd = w & 0x1F
    for k in range(1, window):
        w2 = struct.unpack_from('<I', data, fo + 4*k)[0]
        if (w2 & 0xFFC00000) == 0x91000000 and ((w2 >> 5) & 0x1F) == rd:
            imm12 = (w2 >> 10) & 0xFFF
            if (w2 >> 22) & 1:
                imm12 <<= 12
            return page + imm12
    return page

def identify_cfstr(data, va):
    """cfstring -> str."""
    fo = va - 0x100000000
    if fo + 32 > len(data):
        return None
    q0, q1, q2, q3 = struct.unpack_from('<QQQQ', data, fo)
    for q in (q0, q1, q2, q3):
        if (q >> 48) == 0x0010:
            cfo = q & 0x0000FFFFFFFFFFFF
            if cfo < len(data):
                end = data.find(b'\x00', cfo)
                if 0 <= end - cfo < 300:
                    return data[cfo:end].decode('utf-8', 'replace')
    return None

def main():
    # ---- MAD ----
    mad = load(MAD)
    syms = parse_symtab(mad)
    print(f'mad symbols: {len(syms)}')
    for va in (0x10033b200, 0x10033b21c, 0x10033b730, 0x10034c1d8, 0x10034c22c, 0x1002ec654):
        s = sym_at(syms, va)
        if s:
            print(f'  {hex(va)}: {s[1]!r} (sym={hex(s[0])}, delta={s[2]:#x})')

    disasm_range(mad, 0x10033b200, None, 0x1c, 'thunk 0x10033b200 (7 insns)')
    disasm_range(mad, 0x10034c1b0, None, 0x90, 'caller context 0x10034c1b0-0x10034c240')
    disasm_range(mad, 0x10033b710, None, 0x60, 'maLog mid-function 0x10033b710 (the bl _use_hactivation site)')

    # ---- lockdownd ----
    ld = load(LD)
    ldsyms = parse_symtab(ld)
    print(f'\nlockdownd symbols: {len(ldsyms)}')
    for va in (0x100028634, 0x100094678, 0x10002ba58, 0x10002bac4, 0x10001b668, 0x10002b64c):
        s = sym_at(ldsyms, va)
        if s:
            print(f'  {hex(va)}: {s[1]!r} (sym={hex(s[0])}, delta={s[2]:#x})')

    # lockdownd 0x100094678: identify via cfstring/cstring loads
    print('\n=== lockdownd 0x100094678 first 80 insns (pref read?) ===')
    fo = 0x100094678 - 0x100000000
    cnt = 0
    last_targets = []
    for insn in md.disasm(ld[fo:fo+0x200], 0x100094678):
        line = f'  {hex(insn.address)}: {insn.mnemonic:8s} {insn.op_str}'
        if insn.mnemonic in ('adrp', 'add'):
            t = adrp_add_target(ld, insn.address)
            if t and cnt < 60:
                s = identify_cfstr(ld, t)
                if s:
                    line += f'  ; cfstr={s!r}'
        if insn.mnemonic == 'bl' and insn.op_str.startswith('#'):
            line += f'  ; -> {insn.op_str[1:]}'
        if insn.mnemonic == 'ret':
            print(line)
            break
        print(line)
        cnt += 1
        if cnt >= 80:
            break

    print('\n=== lockdownd 0x100028634 (override gate) first 80 insns ===')
    fo = 0x100028634 - 0x100000000
    cnt = 0
    for insn in md.disasm(ld[fo:fo+0x200], 0x100028634):
        line = f'  {hex(insn.address)}: {insn.mnemonic:8s} {insn.op_str}'
        if insn.mnemonic in ('adrp', 'add'):
            t = adrp_add_target(ld, insn.address)
            if t:
                s = identify_cfstr(ld, t)
                if s:
                    line += f'  ; cfstr={s!r}'
                else:
                    # maybe cstring
                    cfo = t - 0x100000000
                    if 0 <= cfo < len(ld):
                        end = ld.find(b'\x00', cfo)
                        if 0 < end - cfo < 120:
                            seg = ld[cfo:end]
                            if all(32 <= c < 127 for c in seg):
                                line += f'  ; cstr={seg.decode()!r}'
        if insn.mnemonic == 'bl' and insn.op_str.startswith('#'):
            line += f'  ; -> {insn.op_str[1:]}'
        if insn.mnemonic in ('ret', 'retab'):
            print(line)
            break
        print(line)
        cnt += 1
        if cnt >= 80:
            break

    # ---- mad binds: hactivate search ----
    print('\n=== mad CFConstantStrings matching hactivate/Should/Disable ===')
    try:
        with open(BINDS, 'r', encoding='utf-8', errors='replace') as f:
            for line in f:
                low = line.lower()
                if 'hactivate' in low or 'shouldh' in low or 'disableh' in low:
                    print('  ' + line.rstrip())
    except FileNotFoundError:
        print('  binds file not found')

if __name__ == '__main__':
    main()
