import pathlib, re

def dump(path, lo, hi):
    print(f'--- {path} {hex(lo)}..{hex(hi)} ---')
    n = 0
    for ln in pathlib.Path(path).read_text(encoding='utf-8').splitlines():
        mm = re.match(r'^(0x[0-9a-f]+):', ln)
        if mm and lo <= int(mm.group(1), 16) <= hi:
            print(ln); n += 1
    print(f'({n} lines)')

dump('lab/disasm/dispatcher.asm', 0x1002e5a80, 0x1002e5d20)
