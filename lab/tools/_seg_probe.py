import struct, pathlib
buf = pathlib.Path('lab/pulled/kernelcache.24B156.bin').read_bytes()
LC_SEGMENT_64=0x19
LC_FILESET_ENTRY=0x80000035
magic,ct,cst,ft,ncmds,szc,fl,res = struct.unpack_from('<IiiIIIII', buf, 0)
print('ncmds', ncmds)
p=32
entries=[]
for _ in range(ncmds):
    cmd,cs=struct.unpack_from('<II',buf,p)
    if cmd==LC_FILESET_ENTRY:
        vm,fo=struct.unpack_from('<QQ',buf,p+8); no=struct.unpack_from('<I',buf,p+24)[0]
        end=buf.find(b'\0',p+no); name=buf[p+no:end].decode()
        entries.append((name,fo,p))
    p+=cs
entries.sort(key=lambda x:x[1])
print('entries',len(entries))
for name,fo,p in entries[:6]:
    print('='*10,name,hex(fo))
    # parse embedded header
    m,ct2,cst2,ft2,nc2,sz2,fl2,r2=struct.unpack_from('<IiiIIIII',buf,fo)
    q=fo+32
    for _ in range(nc2):
        cmd,cs=struct.unpack_from('<II',buf,q)
        if cmd==LC_SEGMENT_64:
            seg=buf[q+8:q+24].split(b'\0')[0].decode()
            vm,vs,foff,fs=struct.unpack_from('<QQQQ',buf,q+24)
            print(f'  {seg:16} vm={vm:#x} vs={vs:#x} foff={foff:#x} fs={fs:#x}')
        q+=cs
print('first 10 entry fileoffs:', [hex(fo) for _,fo,_ in entries[:10]])
print('last entry', entries[-1][0], hex(entries[-1][1]), 'file size', hex(len(buf)))
# check sections of AppleA7IOP
