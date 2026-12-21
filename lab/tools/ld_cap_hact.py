"""Capstone disassembly of lockdownd get_device_type_internal hactivation region.

Range: 0x10002b7c0 - 0x10002ba80 (covers ShouldHactivate ref @0x10002b84c,
override log strings @0x10002b948-0x10002ba18, bl targets
0x10002ba58 / 0x10001b668 / 0x1000958a8 / 0x100095868).
Also dump the callee bodies of 0x10002ba58 and 0x10002bac4.
"""
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

LD = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd'

CFSTR = {0x1000cdbe0: 'ShouldHactivate', 0x1000cdc80: 'we-are-overriding',
         0x1000cdca0: 'no-hactivation-override', 0x1000cdcc0: 'product_type',
         0x1000cdce0: 'has_telephony+should_hactivate', 0x1000cdd00: 'baseband_class',
         0x1000cdb40: 'MachineHack-unsupported', 0x1000cdba0: 'Overriding-machine',
         0x1000cf700: 'MachineHack', 0x1000cdb00: 'n78', 0x1000cdb20: 'iPod5,1',
         0x1000cdd80: 'ExposedToUntrustedDevices'}

def read_va(va, n):
    with open(LD, 'rb') as f:
        f.seek(va - 0x100000000)
        return f.read(n)

def disasm(start, end, title):
    print(f'\n=== {title} ({hex(start)}-{hex(end)}) ===')
    code = read_va(start, end - start)
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = False
    for insn in md.disasm(code, start):
        extra = ''
        # annotate adrp+add pairs: look back handled by simple immediate print
        if insn.mnemonic == 'adrp':
            extra = ''
        line = f'  {hex(insn.address)}: {insn.mnemonic:8s} {insn.op_str}'
        # resolve bl/b targets to symbol-ish names
        if insn.mnemonic in ('bl', 'b') and insn.op_str.startswith('#'):
            try:
                t = int(insn.op_str[1:], 0)
                if t in CFSTR:
                    line += f'  ; {CFSTR[t]}'
                else:
                    line += f'  ; -> {hex(t)}'
            except ValueError:
                pass
        # resolve add after adrp: track last adrp page
        print(line)

def main():
    # track adrp pages manually: simple two-pass annotation
    start, end = 0x10002b7c0, 0x10002ba80
    print(f'=== region {hex(start)}-{hex(end)} (annotated) ===')
    code = read_va(start, end - start)
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    regs = {}
    for insn in md.disasm(code, start):
        line = f'  {hex(insn.address)}: {insn.mnemonic:8s} {insn.op_str}'
        if insn.mnemonic == 'adrp':
            # compute page
            parts = insn.op_str.split(', ')
            rd = parts[0]
            imm = parts[1].lstrip('#')
            try:
                page = int(imm, 0)
                regs[rd] = page
            except ValueError:
                pass
        elif insn.mnemonic == 'add' and ', #' in insn.op_str:
            parts = insn.op_str.split(', ')
            rd, rn = parts[0], parts[1]
            if rn in regs and len(parts) == 3:
                try:
                    imm = int(parts[2].lstrip('#'), 0)
                    val = regs[rn] + imm
                    if (val & 0xFFF) == 0 and val in regs:
                        pass
                    regs[rd] = val
                    name = CFSTR.get(val, '')
                    if name or (val >> 40) == 0x1000cd:
                        line += f'  ; -> {hex(val)} {name}'
                    elif (val & 0xFFFFFF0000000000) == 0x100000000000:
                        line += f'  ; -> {hex(val)}'
                except ValueError:
                    pass
            elif rd in regs:
                del regs[rd]
        elif insn.mnemonic in ('bl', 'b'):
            if insn.op_str.startswith('#'):
                try:
                    t = int(insn.op_str[1:], 0)
                    line += f'  ; -> {hex(t)}'
                except ValueError:
                    pass
            regs.clear() if insn.mnemonic == 'b' else None
        elif insn.mnemonic == 'ret':
            regs.clear()
        print(line)

    # callee bodies
    for s, e, t in ((0x10002ba58, 0x10002bac4, 'callee 0x10002ba58 (ShouldHactivate path?)'),
                    (0x10002bac4, 0x10002bb40, 'callee 0x10002bac4'),
                    (0x10001b668, 0x10001b6d0, 'callee 0x10001b668 (log formatter?)')):
        disasm(s, e, t)

if __name__ == '__main__':
    main()
