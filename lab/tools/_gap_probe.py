import sys, pathlib
sys.path.insert(0, 'lab/tools')
import kc_parse as K
a = pathlib.Path('lab/pulled/kernelcache.24B119.bin').read_bytes()
b = pathlib.Path('lab/pulled/kernelcache.24B156.bin').read_bytes()
for off in (0x3a6ec2b,0x3ae98ec,0x3b1d0e6,0x3b6314d,0x3c8aeed):
    print(f'== {off:#x}')
    print(' old', a[off-48:off+64])
    print(' new', b[off-48:off+64])
# all segments in 0x3a00000..0x3d00000
hdr=K.parse_header(b,0); ents=[]
for cmd,cs,p in K.iter_commands(b,hdr):
    if cmd!=K.LC_FILESET_ENTRY: continue
    fo=K.u64(b,p+16); no=K.u32(b,p+24); ents.append((K.cstr(b,p+no),fo))
for name,fo in ents:
    sub=K.parse_header(b,fo)
    for seg in K.segment_info(b,sub):
        if 0x3a00000 <= seg['fileoff'] < 0x3d00000:
            print(f'{name:55} {seg["name"]:16} {seg["fileoff"]:#x} {seg["filesize"]:#x}')
