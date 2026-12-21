import sys, pathlib, struct
sys.path.insert(0,'lab/tools')
import kc_parse as K
a=pathlib.Path('lab/pulled/kernelcache.24B119.bin').read_bytes()
b=pathlib.Path('lab/pulled/kernelcache.24B156.bin').read_bytes()
# build section map from new
hdr=K.parse_header(b,0); ents=[]
for cmd,cs,p in K.iter_commands(b,hdr):
    if cmd!=K.LC_FILESET_ENTRY: continue
    fo=K.u64(b,p+16); no=K.u32(b,p+24); ents.append((K.cstr(b,p+no),fo))
secs=[]
for name,fo in ents:
    sub=K.parse_header(b,fo)
    for s in K.section_info(b,sub):
        if s['size'] and s['offset']:
            secs.append((name,s['segname'],s['sectname'],s['offset'],s['size']))
def loc(off):
    best=None
    for x in secs:
        if x[3] <= off < x[3]+x[4] and (best is None or x[4]<best[4]): best=x
    return best
runs=[]; start=None
for i in range(len(a)):
    if a[i]!=b[i]:
        if start is None: start=i
    else:
        if start is not None: runs.append((start,i)); start=None
if start is not None: runs.append((start,len(a)))
def asc(bs): return ''.join(chr(c) if 32<=c<127 else '.' for c in bs)
for s,e in runs:
    hit=loc(s)
    label=f'{hit[0]} {hit[1]}/{hit[2]}' if hit else '<kc-level>'
    print(f'{s:#09x}-{e:#09x} {e-s:3d}B {label}')
    print('   old', asc(a[s:e])[:120])
    print('   new', asc(b[s:e])[:120])
