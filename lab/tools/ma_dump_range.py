import pathlib, re, sys

def dump(path, lo, hi):
    print(f'--- {path} {hex(lo)}..{hex(hi)} ---')
    for ln in pathlib.Path(path).read_text(encoding='utf-8').splitlines():
        mm = re.match(r'^(0x[0-9a-f]+):', ln)
        if mm and lo <= int(mm.group(1), 16) <= hi:
            print(ln)

dump('lab/disasm/handle_session_response.asm', 0x1003299c0, 0x100329a70)
