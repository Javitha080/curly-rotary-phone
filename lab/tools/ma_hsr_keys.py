import importlib.util, pathlib, re
spec = importlib.util.spec_from_file_location('m', 'lab/tools/ma_key_resolve.py')
m = importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)
for slot in (0x1003d0b70, 0x1003d0b78, 0x1003d0b80, 0x1003d0b88, 0x1003d0b90,
             0x1003d0b98, 0x1003d0ba0, 0x1003d0ba8, 0x1003d0bb0):
    try:
        print(hex(slot), m.decode_slot(slot))
    except Exception as e:
        print(hex(slot), 'ERR', e)
print('--- decode step 0x100329360..0x1003294a0 ---')
for ln in pathlib.Path('lab/disasm/handle_session_response.asm').read_text(encoding='utf-8').splitlines():
    mm = re.match(r'^(0x[0-9a-f]+):', ln)
    if mm and 0x100329360 <= int(mm.group(1), 16) <= 0x1003294a0:
        print(ln)
