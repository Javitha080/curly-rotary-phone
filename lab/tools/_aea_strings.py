import pathlib, re, sys
import lief
base = pathlib.Path('lab/pulled/ramdisk')
targets = [base/'usr/local/bin/restored_external', base/'usr/lib/libAppleArchive.dylib', base/'usr/sbin/asr']
pat = re.compile(rb'[ -~]{5,}')
for t in targets:
    if not t.exists():
        print('missing', t); continue
    data = t.read_bytes()
    ss = [m.group().decode('utf-8','replace') for m in pat.finditer(data)]
    hits = [s for s in ss if re.search(r'wkms|AEA1|aea|AppleEncrypted|auth-data|encryptedarchive|https?://', s, re.I)]
    print(f'=== {t} size={len(data)} strings={len(ss)} hits={len(hits)}')
    seen = set()
    for s in hits:
        if s in seen: continue
        seen.add(s)
        if len(seen) <= 60:
            print('   ', s[:180])
    try:
        b = lief.parse(str(t))
        print('    Mach-O:', b.header.machine_type, 'imports:', len(b.imports))
        imp = [i.name for i in b.imports if re.search(r'aea|archive|wkms|aa', i.name, re.I)]
        print('    relevant imports:', sorted(set(imp))[:40])
    except Exception as e:
        print('    lief error', e)
