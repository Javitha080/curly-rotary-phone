import sys, pathlib, struct
sys.path.insert(0, 'lab/tools')
import kc_parse as K
buf = pathlib.Path('lab/pulled/kernelcache.24B156.bin').read_bytes()
hdr = K.parse_header(buf, 0)
entries=[]
for cmd,cs,p in K.iter_commands(buf,hdr):
    if cmd != K.LC_FILESET_ENTRY: continue
    fo=K.u64(buf,p+16); no=K.u32(buf,p+24); entries.append((K.cstr(buf,p+no),fo))
samples=[0x3a6ec2b,0x3ae9006,0x3b1c4e7,0x3b60dae,0x3b6314d,0x3c8aeed,0x427ad1,0x424738,0x74e5b8]
for name,fo in entries:
    sub=K.parse_header(buf,fo)
    for seg in K.segment_info(buf,sub):
        for s in samples:
            if seg['fileoff'] <= s < seg['fileoff']+seg['filesize']:
                print(f'{s:#x} -> {name} seg {seg["name"]} off {seg["fileoff"]:#x} size {seg["filesize"]:#x} (kext {fo:#x})')
