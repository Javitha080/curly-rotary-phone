import lief, struct, sys
p='lab/pulled/ramdisk/usr/local/bin/restored_external'
b=lief.parse(p); secs=list(b.sections)
ranges=[]
for s in secs:
    if s.size and s.offset and s.type.name!='ZEROFILL':
        ranges.append((s.virtual_address, s.virtual_address+s.size, s.offset, s.name))
def read_va(va,n):
    for a,z,off,name in ranges:
        if a<=va<z:
            with open(p,'rb') as f:
                f.seek(off+(va-a)); return f.read(n)
    return b''
def dec(raw):
    if len(raw)<8: return 0
    v=struct.unpack('<Q',raw)[0]; low=v&0xffffffff
    return 0x100000000+low if low else 0
def cstr(va,maxn=200):
    out=b''
    for i in range(maxn):
        c=read_va(va+i,1)
        if not c or c==b'\0': break
        out+=c
    return out.decode('utf-8','replace')
def printable(s): return all(32<=ord(c)<127 for c in s)
cl=[s for s in secs if s.name=='__objc_classlist'][0]
for i in range(cl.size//8):
    cls=dec(read_va(cl.virtual_address+i*8,8))
    if not cls: continue
    raw=read_va(cls,0x28)
    data=dec(raw[0x20:0x28]) or dec(raw[0x18:0x20])
    if not data: continue
    ro=read_va(data,0x50)
    name=cstr(dec(ro[0x18:0x20]))
    if name not in ('DeviceTypeMobileActivation','MASoftwareUpdate','GestaltHlprRestore','WKMSRequest','RestoredHostConnectionBase'):
        continue
    print('='*25, name, hex(data))
    props=dec(ro[0x40:0x48])
    if props:
        hdr=read_va(props,8); entsize,count=struct.unpack('<II',hdr)
        print('props', entsize, count)
        for j in range(count):
            ent=read_va(props+8+j*entsize,16)
            n=dec(ent[0:8]); a=dec(ent[8:16])
            print('   ', cstr(n) if n else '?', '|', cstr(a) if a else '')
    methods=dec(ro[0x20:0x28])
    if methods:
        hdr=read_va(methods,8); entsize,count=struct.unpack('<II',hdr)
        print('methods raw', hex(entsize), count)
        rel = entsize & 0x80000000
        esz = entsize & 0xffff
        for j in range(min(count,80)):
            eva=methods+8+j*esz
            ent=read_va(eva,esz)
            if rel:
                no,to,io=struct.unpack_from('<iii',ent,0)
                # try relative to entry field address
                cands=[eva+no, eva+4+to, eva+8+io]
                # try relative to method list start
                cands2=[methods+no, methods+to, methods+io]
                sel=''
                for c in cands+cands2:
                    s=cstr(c,80)
                    if s and printable(s) and len(s)>1:
                        sel=s; break
                if sel:
                    print('    SEL', sel)
            else:
                n=dec(ent[0:8]); t=dec(ent[8:16]); imp=dec(ent[16:24]) if esz>=24 else 0
                print('    SEL', cstr(n) if n else '?', 'types', cstr(t) if t else '?', 'imp', hex(imp))
