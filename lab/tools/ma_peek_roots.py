import pathlib, struct

BIN = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd')
RAW = BIN.read_bytes()
SEGS = ((0x100000000, 0x0, 0x3d0000),)

def va2off(va):
    for vm, off, sz in SEGS:
        if vm <= va < vm + sz:
            return off + va - vm
    return None

for va in (0x100359d48, 0x10035abcc, 0x10035bb60, 0x10035a328,
           0x10035a650, 0x10035b66e, 0x100359e4b, 0x10035b890, 0x1003586d0,
           0x10035745c, 0x100356698, 0x100354b90, 0x100353c08):
    o = va2off(va)
    if o is None:
        print(hex(va), 'unmapped'); continue
    chunk = RAW[o:o + 96]
    printable = ''.join(chr(c) if 32 <= c < 127 else '.' for c in chunk)
    print(f"{va:#x}: {chunk[:32].hex()}  |{printable[:64]}|")

print('\n--- common tail of copyRootCertificate ---')
lines = pathlib.Path('lab/disasm/copyRootCertificate.txt').read_text(encoding='utf-8').splitlines()
import re
for ln in lines:
    m = re.match(r'^(0x[0-9a-f]+):', ln)
    if m and 0x1003114d0 <= int(m.group(1), 16) <= 0x1003115d0:
        print(ln)
