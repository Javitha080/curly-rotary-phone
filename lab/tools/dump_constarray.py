"""Dump the NSConstantArray at 0x1003fa608 (legacy activation-records dirs) from the target Mach-O."""
import struct
import sys

PATH = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"

try:
    import lief
    have_lief = True
except Exception as e:
    have_lief = False
    print("no lief:", e)


def cstr_at(data, off, maxlen=400):
    end = data.find(b"\x00", off, off + maxlen)
    if end < 0:
        return None
    raw = data[off:end]
    if len(raw) < 2 or any(b < 0x09 for b in raw):
        return None
    try:
        return raw.decode("utf-8")
    except UnicodeDecodeError:
        return None


def main():
    data = open(PATH, "rb").read()
    if not have_lief:
        sys.exit(1)
    fat = lief.MachO.parse(PATH)
    bin_ = fat.at(0)
    imagebase = bin_.imagebase
    print("imagebase", hex(imagebase))

    def va2off(va):
        for seg in bin_.segments:
            start = seg.virtual_address
            if start <= va < start + seg.virtual_size:
                return seg.file_offset + (va - start)
        return None

    target = 0x1003fa608
    off = va2off(target)
    print("target off", hex(off) if off is not None else None)
    if off is None:
        sys.exit(1)

    # Candidate layout A: [isa, count, obj0, obj1, ...]
    # Candidate layout B: [isa, flags/count, ...]; dump several words first.
    words = struct.unpack_from("<8Q", data, off)
    print("raw words:", [hex(w) for w in words])

    for cand_off, label in ((off, "at target"), (off + 8, "target+8"), (off + 16, "target+16")):
        print(f"--- layout guess {label}")
        isa, cnt = struct.unpack_from("<2Q", data, cand_off)
        print("  isa", hex(isa), "cnt", cnt)
        if cnt > 32:
            continue
        for i in range(cnt):
            p = struct.unpack_from("<Q", data, cand_off + 16 + 8 * i)[0]
            o = va2off(p)
            s = cstr_at(data, o) if o is not None else None
            print(f"  [{i}] {hex(p)} -> {s!r}")

    # also dump pointers around the literal
    print("--- nearby pointers")
    for delta in range(0, 0x40, 8):
        p = struct.unpack_from("<Q", data, off + delta)[0]
        o = va2off(p)
        s = cstr_at(data, o) if o is not None else None
        print(hex(target + delta), hex(p), repr(s))


main()
