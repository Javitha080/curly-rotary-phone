"""(1) Full disasm of mad _main (0x10033b21c -> end) with branch annotation;
(2) adrp+add xrefs in mad __text for the 4 hactivation cfstrings;
(3) parse lockdownd LC_DYLD_INFO_ONLY binds -> identify import at GOT 0x1000d1490."""
import struct, sys
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

MAD = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
LD = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd'
OUT = r'C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\main-dump.txt'

md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

CFSTR_MAD = {
    0x1003eee28: 'ShouldHactivate',
    0x1003eeba8: '.hactivateoff',
    0x1003f4bc8: 'DisableHactivation',
    0x1003f7aa8: 'Device is hactivated (not supported).',
    0x1003f9708: 'should_hactivate: %s (fmt)',
    0x1003f4bc8: 'DisableHactivation',
}

def load(path):
    with open(path, 'rb') as f:
        return f.read()

def parse_symtab(data):
    ncmds = struct.unpack_from('<I', data, 16)[0]
    off = 32
    symoff = stroff = None
    nsyms = 0
    for _ in range(ncmds):
        cmd, cmdsz = struct.unpack_from('<II', data, off)
        if cmd == 0x2:
            symoff, nsyms, stroff, strsize = struct.unpack_from('<IIII', data, off+8)
        off += cmdsz
    if symoff is None:
        return []
    syms = []
    for i in range(nsyms):
        so = symoff + i * 16
        n_strx, n_type, n_sect, n_desc, n_value = struct.unpack_from('<IBBhQ', data, so)
        if n_value == 0:
            continue
        end = data.find(b'\x00', stroff + n_strx)
        name = data[stroff + n_strx:end].decode('utf-8', 'replace')
        syms.append((n_value, name))
    syms.sort()
    return syms

def sym_le(syms, va):
    best = None
    for v, n in syms:
        if v == va:
            return n
        if v < va:
            best = (v, n)
        else:
            break
    if best:
        return f'{best[1]}+{va-best[0]:#x}'
    return '?'

def cfstr_at(data, va):
    fo = va - 0x100000000
    if not (0 <= fo < len(data) - 32):
        return None
    qs = struct.unpack_from('<QQQQ', data, fo)
    for q in qs:
        if (q >> 48) == 0x0010:
            cfo = q & 0x0000FFFFFFFFFFFF
            if cfo < len(data):
                end = data.find(b'\x00', cfo)
                if 0 < end - cfo < 300:
                    return data[cfo:end].decode('utf-8', 'replace')
    return None

def resolve_adrp_add(data, va, window=6):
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
        if (w2 & 0xFC000000) in (0x94000000, 0x14000000):
            break
    return None

def main():
    mad = load(MAD)
    syms = parse_symtab(mad)

    # ---- (1) _main full disasm ----
    start = 0x10033b21c
    # find function end: next symbol after start
    end = None
    for v, n in syms:
        if v > start:
            end = v
            break
    if end is None or end - start > 0x4000:
        end = start + 0x2000
    print(f'_main: {hex(start)} .. {hex(end)} ({end-start} bytes)')
    lines = []
    fo = start - 0x100000000
    last_adrp = {}
    for insn in md.disasm(mad[fo:fo + (end - start)], start):
        line = f'{hex(insn.address)}: {insn.mnemonic:8s} {insn.op_str}'
        if insn.mnemonic == 'adrp':
            t = resolve_adrp_add(mad, insn.address)
            if t:
                last_adrp[insn.op_str.split(',')[0]] = t
                s = cfstr_at(mad, t)
                if s:
                    line += f'  ; {s!r}'
                else:
                    line += f'  ; {hex(t)}'
        elif insn.mnemonic == 'add' and ', #' in insn.op_str:
            rd = insn.op_str.split(',')[0]
            if rd in last_adrp:
                try:
                    imm = int(insn.op_str.rsplit(',', 1)[1].strip().lstrip('#'), 0)
                    t = last_adrp[rd] + imm
                    s = cfstr_at(mad, t)
                    if s:
                        line += f'  ; {s!r}'
                except ValueError:
                    pass
        if insn.mnemonic in ('b', 'bl', 'b.eq', 'b.ne', 'b.hi', 'b.lo', 'b.cc', 'b.cs',
                             'b.ge', 'b.lt', 'b.gt', 'b.le', 'b.mi', 'b.pl', 'b.vs',
                             'b.vc', 'b.al', 'cbz', 'cbnz', 'tbz', 'tbnz') and '#' in insn.op_str:
            try:
                t = int(insn.op_str.rsplit('#', 1)[1], 0)
                nm = sym_le(syms, t)
                line += f'  ; -> {hex(t)} {nm}'
            except ValueError:
                pass
        lines.append(line)
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines))
    print(f'wrote {len(lines)} insns -> {OUT}')

    # ---- (2) xrefs for the 4 cfstrings ----
    print('\n=== mad cfstring xrefs ===')
    targets = set(CFSTR_MAD)
    tva, tsz, tfo = 0x100001780, 0x34ca7c, 0x1780
    blob = mad[tfo:tfo+tsz]
    hits = {t: [] for t in targets}
    for i in range(0, len(blob)-3, 4):
        w = struct.unpack_from('<I', blob, i)[0]
        if (w >> 24) & 0x1F != 0x10 or (w & 0x80000000) == 0:
            continue
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= (1 << 21)
        pc = tva + i
        page = (pc & ~0xFFF) + (imm << 12)
        rd = w & 0x1F
        for k in range(1, 6):
            if i + 4*k + 4 > len(blob):
                break
            w2 = struct.unpack_from('<I', blob, i + 4*k)[0]
            if (w2 & 0xFFC00000) == 0x91000000 and ((w2 >> 5) & 0x1F) == rd:
                imm12 = (w2 >> 10) & 0xFFF
                if (w2 >> 22) & 1:
                    imm12 <<= 12
                val = page + imm12
                if val in targets:
                    hits[val].append(pc)
                break
    for t, pcs in hits.items():
        name = CFSTR_MAD[t]
        print(f'\n{name!r} @ {hex(t)}: {len(pcs)} refs')
        for pc in pcs:
            print(f'  {hex(pc)}  in {sym_le(syms, pc)}')

    # ---- (3) lockdownd bind parse ----
    print('\n=== lockdownd dyld binds near GOT 0x1000d1490 ===')
    ld = load(LD)
    ncmds = struct.unpack_from('<I', ld, 16)[0]
    off = 32
    bind_off = bind_size = None
    segs = []  # (vmaddr, fileoff, vmsize)
    for _ in range(ncmds):
        cmd, cmdsz = struct.unpack_from('<II', ld, off)
        if cmd == 0x80000022:  # LC_DYLD_INFO_ONLY
            bind_off, bind_size = struct.unpack_from('<II', ld, off+8)
        elif cmd == 0x19:
            segname = ld[off+8:off+24].split(b'\x00')[0].decode()
            vmaddr, vmsz = struct.unpack_from('<QQ', ld, off+24)
            fileoff = struct.unpack_from('<Q', ld, off+40)[0]
            segs.append((segname, vmaddr, vmsz, fileoff))
        off += cmdsz
    if bind_off is None:
        print('no dyld info')
        return
    # parse bind opcodes
    stream = ld[bind_off:bind_off+bind_size]
    p = 0
    seg_idx = 0
    seg_offset = 0
    sym_name = None
    sym_flags = 0
    type_ = 0
    seg_addend = 0
    results = []
    def read_uleb(s, i):
        v = 0; sh = 0
        while True:
            b = s[i]; i += 1
            v |= (b & 0x7f) << sh
            if not (b & 0x80):
                return v, i
            sh += 7
    BIND_OPCODE_DONE = 0x00
    BIND_OPCODE_SET_DYLIB_ORDINAL_IMM = 0x10
    BIND_OPCODE_SET_DYLIB_ORDINAL_ULEB = 0x20
    BIND_OPCODE_SET_SYMBOL_TRAILING_FLAGS_IMM = 0x30
    BIND_OPCODE_SET_TYPE_IMM = 0x40
    BIND_OPCODE_SET_ADDEND_SLEB = 0x50
    BIND_OPCODE_SET_SEGMENT_AND_OFFSET_ULEB = 0x60
    BIND_OPCODE_ADD_ADDR_ULEB = 0x70
    BIND_OPCODE_DO_BIND_ADD_ADDR_ULEB = 0x80
    BIND_OPCODE_DO_BIND_ADD_ADDR_IMM_SCALED = 0x90
    BIND_OPCODE_DO_BIND_ULEB_TIMES_SKIPPING_ULEB = 0xA0
    try:
        while p < len(stream):
            b = stream[p]; p += 1
            opcode = b & 0xF0
            imm = b & 0x0F
            if opcode == BIND_OPCODE_DONE:
                break
            elif opcode == BIND_OPCODE_SET_DYLIB_ORDINAL_IMM:
                pass
            elif opcode == BIND_OPCODE_SET_DYLIB_ORDINAL_ULEB:
                _, p = read_uleb(stream, p)
            elif opcode == BIND_OPCODE_SET_SYMBOL_TRAILING_FLAGS_IMM:
                end = stream.index(b'\x00', p)
                sym_name = stream[p:end].decode()
                sym_flags = imm
                p = end + 1
            elif opcode == BIND_OPCODE_SET_TYPE_IMM:
                type_ = imm
            elif opcode == BIND_OPCODE_SET_ADDEND_SLEB:
                # skip sleb
                while stream[p] & 0x80:
                    p += 1
                p += 1
            elif opcode == BIND_OPCODE_SET_SEGMENT_AND_OFFSET_ULEB:
                seg_idx = imm
                seg_offset, p = read_uleb(stream, p)
            elif opcode == BIND_OPCODE_ADD_ADDR_ULEB:
                addv, p = read_uleb(stream, p)
                seg_offset += addv
            elif opcode == BIND_OPCODE_DO_BIND_ADD_ADDR_ULEB:
                if seg_idx < len(segs):
                    va = segs[seg_idx][1] + seg_offset
                    results.append((va, sym_name))
                addv, p = read_uleb(stream, p)
                seg_offset += addv + 8
            elif opcode == BIND_OPCODE_DO_BIND_ADD_ADDR_IMM_SCALED:
                if seg_idx < len(segs):
                    va = segs[seg_idx][1] + seg_offset
                    results.append((va, sym_name))
                seg_offset += imm * 8 + 8
            elif opcode == BIND_OPCODE_DO_BIND_ULEB_TIMES_SKIPPING_ULEB:
                count, p = read_uleb(stream, p)
                skip, p = read_uleb(stream, p)
                for _ in range(count):
                    if seg_idx < len(segs):
                        va = segs[seg_idx][1] + seg_offset
                        results.append((va, sym_name))
                    seg_offset += skip + 8
            else:
                print(f'  unknown opcode {opcode:#x} at {p-1}')
                break
    except Exception as e:
        print(f'  parse error: {e}')
    # find target GOT
    want = 0x1000d1490
    near = [(va, n) for va, n in results if want - 0x40 <= va <= want + 0x40]
    print(f'total binds: {len(results)}; near {hex(want)}:')
    for va, n in near:
        mark = '  <== STUB 0x100094678' if va == want else ''
        print(f'  {hex(va)}: {n}{mark}')
    # also print binds for other stubs used by helper: 0x100093f78 etc.
    # each stub: find its got via disasm — do generic: list all binds sorted, show first 40
    print('\nfirst 30 binds:')
    for va, n in sorted(results)[:30]:
        print(f'  {hex(va)}: {n}')

if __name__ == '__main__':
    main()
