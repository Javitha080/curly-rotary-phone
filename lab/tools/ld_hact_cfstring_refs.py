import struct, pathlib
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

ld = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd').read_bytes()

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

secs = sections(ld)
taddr = toff = tsize = None
for seg, sect, addr, size, fileoff in secs:
    if seg == '__TEXT' and sect == '__text':
        taddr, toff, tsize = addr, fileoff, size

region = ld[toff:toff+tsize]

# Key cfstring VAs to find references to
targets = {
    0x1000cdbe0: 'ShouldHactivate',
    0x1000cdc80: 'we are overriding hactivation',
    0x1000cdca0: 'no hactivation override detected',
    0x1000cdcc0: 'product_type: %@',
    0x1000cdce0: 'has_telephony: %s, should_hactivate: %s',
    0x1000cdd00: 'baseband_class: %d, cert_type %d',
    0x1000cdb40: 'MachineHack value of ...',
    0x1000cdba0: 'Overriding machine type with',
    0x1000cf700: 'MachineHack',
    0x1000c9dc0: 'FactoryActivated',
    0x1000ce120: 'ActivationState',
    0x1000ce540: 'BrickState',
    0x1000cf180: 'SetupDone',
    0x1000cf1c0: 'SetupFinishedAllSteps',
}

md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

# Scan __text for adrp+add pairs that compute any target address
# adrp: op0=10000, immlo=[31:29], immhi=[23:5], Rd=[4:0]
# add (immediate, 64-bit): op=1, S=0, sh=[23:22], imm12=[21:10], Rn=[9:5], Rd=[4:0]
# add (immediate, 32-bit): op=0, S=0, sh=[23:22], imm12=[21:10], Rn=[9:5], Rd=[4:0]

def sx(v, b): return v - (1<<b) if v & (1<<(b-1)) else v

found = {va: [] for va in targets}

for i in range(0, len(region)-8, 4):
    w = struct.unpack_from('<I', region, i)[0]
    
    # Check if ADRP
    if (w & 0x9F000000) != 0x10000000:
        continue
    
    # Decode ADRP
    rd_adrp = w & 0x1F
    immlo = (w >> 29) & 0x3
    immhi = (w >> 5) & 0x7FFFF
    imm = sx((immhi << 2) | immlo, 21) << 12
    adrp_pc = taddr + i
    adrp_target = (adrp_pc & ~0xFFF) + imm
    
    # Look ahead up to 8 instructions for ADD that uses this ADRP result
    for j in range(1, 9):
        if i + 4*j + 4 > len(region):
            break
        w2 = struct.unpack_from('<I', region, i + 4*j)[0]
        
        # ADD immediate (64-bit): 1001000100 sh imm12 Rn Rd
        if (w2 & 0xFF800000) == 0x91000000:
            rd_add = w2 & 0x1F
            rn_add = (w2 >> 5) & 0x1F
            imm12 = (w2 >> 10) & 0xFFF
            sh = (w2 >> 22) & 0x1
            if sh:
                imm12 <<= 12
            if rn_add == rd_adrp:
                computed = adrp_target + imm12
                if computed in targets:
                    add_pc = taddr + i + 4*j
                    found[computed].append((adrp_pc, add_pc))
        
        # Also check for ADR (not ADRP) that directly targets
        # ADR: op=0, immlo, immhi, Rd
        # Already handled above since ADRP check would fail
        
        # Check for ADD (register) where one source is the ADRP result
        # ADD (shifted register): 10001011 shift 0 Rm imm6 Rn Rd
        if (w2 & 0xFF800000) == 0x8B000000:
            rd_add = w2 & 0x1F
            rn_add = (w2 >> 5) & 0x1F
            rm_add = (w2 >> 16) & 0x1F
            if rn_add == rd_adrp or rm_add == rd_adrp:
                # Can't easily compute without register state, skip
                pass

# Also check for ADR (not ADRP) that directly loads target
for i in range(0, len(region)-4, 4):
    w = struct.unpack_from('<I', region, i)[0]
    
    # ADR: op=0, immlo=[31:29], immhi=[23:5], Rd=[4:0]
    if (w & 0x9F000000) == 0x10000000:
        rd = w & 0x1F
        immlo = (w >> 29) & 0x3
        immhi = (w >> 5) & 0x7FFFF
        imm = sx((immhi << 2) | immlo, 21)
        adr_pc = taddr + i
        adr_target = adr_pc + imm
        if adr_target in targets:
            found[adr_target].append((adr_pc, adr_pc))

# Print results
print('=== adrp+add refs to hactivation cfstrings ===')
for va, name in sorted(targets.items()):
    refs = found[va]
    if refs:
        print(f'  0x{va:x} ({name}):')
        for adrp_pc, add_pc in refs:
            print(f'    adrp @ 0x{adrp_pc:x}, add @ 0x{add_pc:x}')
    else:
        print(f'  0x{va:x} ({name}): NO REFS')

# Also search for any instruction that references the __const cells
# The __const cells are at known VAs - find adrp+add to those
print()
print('=== __const cell refs (hactivation-related) ===')

# Get __const section
const_addr = const_off = const_size = None
for seg, sect, addr, size, fileoff in secs:
    if seg == '__DATA_CONST' and sect == '__const':
        const_addr, const_off, const_size = addr, fileoff, size

# Read cells that point to hactivation cfstrings
hact_cfstrings = set(targets.keys())
hact_cells = {}  # cell_va -> target_cfstring_va

for fo_off in range(0, const_size - 8, 8):
    cell_va = const_addr + fo_off
    val = struct.unpack_from('<Q', ld, const_off + fo_off)[0]
    # Fixup encoding: high 16 bits = 0x0010, low 48 bits = actual VA
    actual = val & 0xFFFFFFFFFFFF
    if actual in hact_cfstrings:
        hact_cells[cell_va] = actual

print(f'Found {len(hact_cells)} cells pointing to hactivation cfstrings:')
for cell_va, target in sorted(hact_cells.items()):
    print(f'  cell 0x{cell_va:x} -> cfstring 0x{target:x} ({targets[target]})')

# Now find code refs to these cells
print()
print('=== adrp+add refs to __const cells ===')
for cell_va, target in sorted(hact_cells.items()):
    page = cell_va & ~0xFFF
    imm12 = cell_va & 0xFFF
    
    refs = []
    for i in range(0, len(region)-8, 4):
        w = struct.unpack_from('<I', region, i)[0]
        if (w & 0x9F000000) != 0x10000000:
            continue
        rd_adrp = w & 0x1F
        immlo = (w >> 29) & 0x3
        immhi = (w >> 5) & 0x7FFFF
        imm = sx((immhi << 2) | immlo, 21) << 12
        adrp_pc = taddr + i
        adrp_target = (adrp_pc & ~0xFFF) + imm
        
        if adrp_target != page:
            continue
        
        for j in range(1, 9):
            if i + 4*j + 4 > len(region):
                break
            w2 = struct.unpack_from('<I', region, i + 4*j)[0]
            if (w2 & 0xFF800000) == 0x91000000:
                rd_add = w2 & 0x1F
                rn_add = (w2 >> 5) & 0x1F
                add_imm = (w2 >> 10) & 0xFFF
                sh = (w2 >> 22) & 0x1
                if sh:
                    add_imm <<= 12
                if rn_add == rd_adrp:
                    computed = adrp_target + add_imm
                    if computed == cell_va:
                        add_pc = taddr + i + 4*j
                        refs.append((adrp_pc, add_pc))
                        break
    
    if refs:
        print(f'  cell 0x{cell_va:x} ({targets[target]}):')
        for adrp_pc, add_pc in refs:
            print(f'    adrp @ 0x{adrp_pc:x}, add @ 0x{add_pc:x}')
    else:
        print(f'  cell 0x{cell_va:x} ({targets[target]}): NO REFS')
