import sys, struct
sys.path.insert(0, "lab/tools")
import fastdis


def read_at(d, secs, va, n):
    for s in secs:
        if s.addr <= va and va + n <= s.addr + s.size:
            off = s.offset + (va - s.addr)
            return d[off:off + n]
    return b""


def parse_descriptor(path, desc, label):
    d, secs = fastdis.sections(path)
    b = read_at(d, secs, desc, 28)
    if len(b) < 28:
        print(label, "no bytes at", hex(desc))
        return
    flags, parent, nmrel, accrel, flrel, nf, fo = struct.unpack_from("<IiiiiII", b, 0)
    # Name relative is from its own field; Fields relative appears to be from desc+0x10 too.
    nmva = (desc + 8) + nmrel
    fields = (desc + 16) + flrel
    nm = read_at(d, secs, nmva, 48).split(b"\0")[0]
    print(f"== {label} desc={desc:#x} flags={flags:#x} name={nm!r} fields={fields:#x} nf={nf} fovec={fo}")
    fb = read_at(d, secs, fields, 16)
    if len(fb) < 16:
        return
    fm, fsup, fkind, frecsz, fn = struct.unpack_from("<iiHHI", fb, 0)
    if fm:
        print(f"  fmangled={fm} -> {read_at(d,secs,fields+fm,80).split(b'\\0')[0]!r}")
    if fsup:
        print(f"  fsuper={fsup} -> {read_at(d,secs,fields+4+fsup,80).split(b'\\0')[0]!r}")
    print(f"  fkind={fkind} frecsz={frecsz} fnum={fn}")
    recbase = fields + 16
    for i in range(min(fn, 24)):
        rec = recbase + i * frecsz
        rb = read_at(d, secs, rec, 12)
        if len(rb) < 12:
            break
        fl, mn, fnm = struct.unpack_from("<Iii", rb, 0)
        def cstr(rel, own):
            va = own + rel
            z = read_at(d, secs, va, 96).split(b"\0")[0]
            return z.decode("utf-8", "replace")
        print(f"    [{i}] flags={fl:#x} type={cstr(mn, rec+4)!r} name={cstr(fnm, rec+8)!r}")


if __name__ == "__main__":
    path = sys.argv[1]
    for a in sys.argv[2:]:
        parse_descriptor(path, int(a, 16), a)
