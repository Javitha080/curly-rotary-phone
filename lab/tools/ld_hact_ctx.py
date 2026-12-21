import struct, pathlib
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

def sections(data):
    ncmds = struct.unpack_from('<I', data, 16)[0]
    off = 32; out = []
    for i in range(ncmds):
        cmd, cmdsize = struct.unpack_from('<II', data, off)
        if cmd == 0x19:
            nsects = struct.unpack_from('<I', data, off + 64)[0]
            so = off + 72
            for _ in range(nsects):
                sectname = data[so:so+16].split(b'\0')[0].decode()
                segname = data[so+16:so+32].split(b'\0')[0].decode()
                addr, size = struct.unpack_from('<QQ', data, so + 32)
                fileoff = struct.unpack_from('<I', data, so + 48)[0]
                out.append((segname, sectname, addr, size, fileoff))
                so += 80
        off += cmdsize
    return out

md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
ld = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd').read_bytes()
secs = sections(ld)
taddr = toff = tsize = None
for seg, sect, addr, size, fileoff in secs:
    if seg == '__TEXT' and sect == '__text':
        taddr, toff, tsize = addr, fileoff, size
region = ld[toff:toff+tsize]

def cstr_at(va):
    fo = va - 0x100000000
    if 0 <= fo < len(ld):
        end = ld.index(b'\x00', fo)
        try:
            return ld[fo:end].decode('utf-8')
        except Exception:
            return None
    return None

hits = {
    0x100011d10: 'dev board str',
    0x10001e734: 'product_type 1',
    0x100021f14: 'product_type 2',
    0x10002dcbc: 'we are overriding hactivation',
}

for va, name in sorted(hits.items()):
    print('\n===== 0x%x (%s) =====' % (va, name))
    start = va - 0xC0
    buf = region[start - taddr: va - taddr + 0x60]
    for ins in md.disasm(buf, start):
        line = '  0x%x: %s %s' % (ins.address, ins.mnemonic, ins.op_str)
        if ins.address == va:
            line += '   <== HIT'
        # annotate string refs
        if ins.mnemonic in ('add', 'adrp') and '#0x1000a3' in ins.op_str:
            try:
                v = int(ins.op_str.split('#')[1], 16)
                s = cstr_at(v)
                if s: line += '   ; %r' % s
            except Exception:
                pass
        print(line)
