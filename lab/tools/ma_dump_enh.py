import pathlib, re

def dump(path, lo, hi):
    print(f'--- {path} {hex(lo)}..{hex(hi)} ---')
    for ln in pathlib.Path(path).read_text(encoding='utf-8').splitlines():
        mm = re.match(r'^(0x[0-9a-f]+):', ln)
        if mm and lo <= int(mm.group(1), 16) <= hi:
            print(ln)

dump('lab/disasm/verify_activation_record_certificates.asm', 0x100324430, 0x100324690)
