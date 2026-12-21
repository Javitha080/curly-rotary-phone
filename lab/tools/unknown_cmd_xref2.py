"""Broader xref hunt for the unknown-command error:
 - full-string search variants
 - plain (untagged) pointer search
 - full __TEXT adrp+add scan (find real __TEXT size from mach header)
 - adrp+ldr pattern (pointer loaded from data)
"""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
data = open(BIN, "rb").read()
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

# --- string variants
for s in (b"Received unknown command", b"unknown command", b"Unknown command"):
    pos = []
    i = data.find(s)
    while i >= 0:
        pos.append(0x100000000 + i)
        i = data.find(s, i + 1)
    print(f"{s!r}: {[hex(p) for p in pos]}")
    # dump the full cstring at each
    for p in pos:
        off = p - 0x100000000
        end = data.index(b"\x00", off)
        print("   full:", data[off:end])

# --- find __TEXT size from mach-o header (LC_SEGMENT_64 cmd 0x19)
# header: magic(4) cputype(4) cpusubtype(4) filetype(4) ncmds(4) sizeofcmds(4) flags(4) [reserved(4) if 64]
magic, cputype, cpusub, filetype, ncmds, sizeofcmds, flags = struct.unpack_from("<IiiIIII", data, 0)
print(f"\nmagic={magic:#x} ncmds={ncmds} sizeofcmds={sizeofcmds:#x}")
off = 32
text_size = None
for _ in range(ncmds):
    cmd, cmdsize = struct.unpack_from("<II", data, off)
    if cmd == 0x19:  # LC_SEGMENT_64
        segname = data[off + 8:off + 24].split(b"\x00")[0].decode()
        vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", data, off + 24)
        if segname == "__TEXT":
            text_size = filesize
            print(f"__TEXT vmaddr={vmaddr:#x} vmsize={vmsize:#x} filesize={filesize:#x}")
    off += cmdsize

# --- adrp+add scan over full __TEXT
TARGET = 0x1003b6578
scan_len = text_size or len(data)
hits = []
for o in range(0, scan_len - 4, 4):
    w = struct.unpack_from("<I", data, o)[0]
    if (w & 0x9F000000) != 0x90000000:
        continue
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    pc = 0x100000000 + o
    page = (pc & ~0xFFF) + (imm << 12)
    if not (0x1003b6000 <= page < 0x1003b7000):
        continue
    rd = w & 0x1F
    w2 = struct.unpack_from("<I", data, o + 4)[0]
    # ADD immediate
    if (w2 & 0xFFC00000) == 0x91000000:
        imm12 = (w2 >> 10) & 0xFFF
        rn = (w2 >> 5) & 0x1F
        rd2 = w2 & 0x1F
        if rn == rd and rd2 == rd and page + imm12 == TARGET:
            hits.append(("add", pc))
    # LDR immediate (unsigned) 1111100101 imm12 Rn Rt  -> load pointer from data
    if (w2 & 0xFFC00000) == 0xF9400000:
        imm12 = ((w2 >> 10) & 0xFFF) * 8
        rn = (w2 >> 5) & 0x1F
        rt = w2 & 0x1F
        if rn == rd:
            loc = page + imm12
            # does that location hold TARGET (plain or tagged)?
            lo = loc - 0x100000000
            if 0 <= lo < len(data) - 8:
                val = struct.unpack_from("<Q", data, lo)[0]
                if val == TARGET or val == ((TARGET - 0x100000000) | 0x0008000000000000):
                    hits.append(("ldr", pc, hex(loc), hex(val)))
print("\nfull-text hits:", [(t, hex(p)) + tuple(rest) for t, p, *rest in hits])

# --- plain pointer search anywhere
for val, tag in ((0x1003b6578, ""), ((0x1003b6578 - 0x100000000) | 0x0008000000000000, "tagged")):
    pat = struct.pack("<Q", val)
    j = data.find(pat)
    locs = []
    while j >= 0:
        locs.append(hex(0x100000000 + j))
        j = data.find(pat, j + 1)
    print(f"ptr {val:#x} {tag}: {locs[:20]}{' ...' if len(locs) > 20 else ''} (n={len(locs)})")
