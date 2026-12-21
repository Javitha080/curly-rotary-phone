"""Minimal ObjC class/method dumper for arm64e Mach-O with chained fixups.

usage: py rp_objcdump.py <macho> [ClassName ...]
       py rp_objcdump.py <macho> --all
"""
import struct
import sys

sys.path.insert(0, "lab/tools")
import fastdis  # noqa: E402

IMAGE_BASE = 0x100000000


class Img:
    def __init__(self, path):
        self.d, self.secs = fastdis.sections(path)

    def sec_of(self, va):
        for s in self.secs:
            if s.addr <= va < s.addr + s.size:
                return s
        return None

    def read(self, va, n):
        s = self.sec_of(va)
        if not s:
            return None
        o = s.offset + (va - s.addr)
        if o + n > s.offset + s.size:
            return None
        return self.d[o:o + n]

    def u32(self, va):
        b = self.read(va, 4)
        return struct.unpack("<I", b)[0] if b else None

    def i32(self, va):
        b = self.read(va, 4)
        return struct.unpack("<i", b)[0] if b else None

    def u64(self, va):
        b = self.read(va, 8)
        return struct.unpack("<Q", b)[0] if b else None

    def ptr(self, va):
        """Decode a chained-fixup rebase pointer stored at va."""
        q = self.u64(va)
        if q is None:
            return None
        if (q >> 62) & 1:
            return None  # bind, not rebase
        if (q >> 63) & 1:
            # arm64e auth rebase
            return IMAGE_BASE + (q & 0xFFFFFFFF)
        # dyld_chained_ptr_64_rebase
        return IMAGE_BASE + (q & 0xFFFFFFFFF)

    def cstr(self, va, lim=200):
        b = self.read(va, lim)
        if not b:
            return None
        z = b.find(b"\x00")
        if z < 0:
            return None
        try:
            return b[:z].decode("utf-8", "replace")
        except Exception:
            return None

    def classlist(self):
        out = []
        for s in self.secs:
            if s.name != "__objc_classlist":
                continue
            n = s.size // 8
            for i in range(n):
                cls = self.ptr(s.addr + i * 8)
                if cls:
                    out.append(cls)
        return out

    def class_name(self, cls):
        ro = self.ptr(cls + 0x20)
        if not ro:
            return None
        ro &= ~7
        namep = self.ptr(ro + 0x18)
        return self.cstr(namep) if namep else None

    def class_methods(self, cls):
        ro = self.ptr(cls + 0x20)
        if not ro:
            return []
        ro &= ~7
        out = []
        for base in (0x20, 0x28):  # baseMethods, then baseProperties? only 0x20 is methods
            ml = self.ptr(ro + base)
            if not ml:
                continue
            out.extend(self.method_list(ml))
            if base == 0x20:
                break
        return out

    def method_list(self, ml):
        hdr = self.read(ml, 8)
        if not hdr:
            return []
        entsize_flags, count = struct.unpack("<II", hdr)
        rel = bool(entsize_flags & 0x80000000)
        entsize = entsize_flags & 0xFFFC
        if entsize < 8:
            entsize = 12 if rel else 24
        out = []
        for i in range(min(count, 2000)):
            e = ml + 8 + i * entsize
            if rel:
                nr = self.i32(e)
                ir = self.i32(e + 8)
                if nr is None or ir is None:
                    continue
                selref = e + nr
                q = self.u64(selref)
                if q is None:
                    continue
                namep = IMAGE_BASE + (q & 0xFFFFFFFF)
                imp = e + ir
            else:
                namep = self.ptr(e)
                imp = self.ptr(e + 16)
                if not namep:
                    continue
            nm = self.cstr(namep)
            if nm:
                out.append((nm, imp))
        return out


def main(argv):
    img = Img(argv[1])
    want = set(argv[2:])
    all_ = "--all" in want
    for cls in img.classlist():
        nm = img.class_name(cls)
        if not nm:
            continue
        if not all_ and nm not in want:
            continue
        print(f"\n== {nm} @ {cls:#x}")
        for sel, imp in img.class_methods(cls):
            print(f"   {imp:#x}  -[{nm} {sel}]")


if __name__ == "__main__":
    main(sys.argv)
