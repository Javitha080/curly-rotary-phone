import lief, struct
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
cl=[s for s in secs if s.name=='__objc_classlist'][0]
classes=[]
for i in range(cl.size//8):
    cls=dec(read_va(cl.virtual_address+i*8,8))
    if not cls: continue
    raw=read_va(cls,0x28)
    data=dec(raw[0x20:0x28]) or dec(raw[0x18:0x20])
    if not data: continue
    ro=read_va(data,0x50)
    name=cstr(dec(ro[0x18:0x20]))
    classes.append((name,data,ro))
for name,data,ro in classes:
    if name not in ('DeviceTypeMobileActivation','MASoftwareUpdate','GestaltHlprRestore','WKMSRequest','RestoredHostConnectionBase','RamrodRestoreMessagePlist'):
        continue
    print('='*20, name, hex(data))
    for field, label in ((0x20,'methods'),(0x40,'props')):
        lp=dec(ro[field:field+8])
        if not lp or lp==0x100000000: 
            print(label,'none'); continue
        hdr=read_va(lp,8)
        if len(hdr)<8: print(label,'bad'); continue
        entsize,count=struct.unpack('<II',hdr)
        print(label,'entsize',entsize,'count',count)
        for j in range(min(count,40)):
            ent=read_va(lp+8+j*entsize, entsize)
            if len(ent)<16: break
            n=dec(ent[0:8]); a=dec(ent[8:16])
            ns=cstr(n) if n else '?'
            extra=''
            if label=='props':
                extra=' attrs='+cstr(a) if a else ''
            else:
                t=dec(ent[8:16]); imp=dec(ent[16:24]) if len(ent)>=24 else 0
                extra=f' types={cstr(t)} imp={imp:#x}' if t else ''
            print('   ',ns,extra)
