#!/usr/bin/env python3
"""Minimal Mach-O arm64 reader/disassembler for the 24B156 activation daemon.

Read-only. Parses LC_SEGMENT_64, LC_SYMTAB and LC_DYLD_CHAINED_FIXUPS so that
`bl` targets inside __stubs resolve to real import names, then disassembles with
capstone. No external disassembler required.
"""
import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

LC_SEGMENT_64 = 0x19
LC_SYMTAB = 0x2
LC_DYLD_CHAINED_FIXUPS = 0x80000034


class MachO:
    def __init__(self, path):
        self.path = path
        with open(path, "rb") as f:
            self.data = f.read()
        magic = struct.unpack_from("<I", self.data, 0)[0]
        if magic != 0xFEEDFACF:
            raise SystemExit(f"not a thin 64-bit Mach-O (magic {magic:#x})")
        (self.cputype, self.cpusubtype, self.filetype, self.ncmds,
         self.sizeofcmds, self.flags, _res) = struct.unpack_from("<IIIIII I", self.data, 4)
        self.segments = []
        self.sections = []
        self.symbols = []
        self.sym_by_addr = {}
        self.imports = []        # ordinal -> name
        self.bind_slots = {}     # vmaddr of pointer slot -> import name
        self._parse()

    # ---------- parsing ----------
    def _parse(self):
        off = 32
        symtab = None
        chained = None
        for _ in range(self.ncmds):
            cmd, cmdsize = struct.unpack_from("<II", self.data, off)
            if cmd == LC_SEGMENT_64:
                name = self.data[off + 8:off + 24].split(b"\0")[0].decode()
                vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", self.data, off + 24)
                nsects = struct.unpack_from("<I", self.data, off + 64)[0]
                seg = dict(name=name, vmaddr=vmaddr, vmsize=vmsize,
                           fileoff=fileoff, filesize=filesize, index=len(self.segments))
                self.segments.append(seg)
                soff = off + 72
                for _s in range(nsects):
                    sname = self.data[soff:soff + 16].split(b"\0")[0].decode()
                    segname = self.data[soff + 16:soff + 32].split(b"\0")[0].decode()
                    addr, size = struct.unpack_from("<QQ", self.data, soff + 32)
                    offset = struct.unpack_from("<I", self.data, soff + 48)[0]
                    self.sections.append(dict(name=sname, seg=segname, addr=addr,
                                              size=size, offset=offset))
                    soff += 80
            elif cmd == LC_SYMTAB:
                symtab = struct.unpack_from("<IIII", self.data, off + 8)
            elif cmd == LC_DYLD_CHAINED_FIXUPS:
                dataoff, datasize = struct.unpack_from("<II", self.data, off + 8)
                chained = (dataoff, datasize)
            off += cmdsize

        if symtab:
            symoff, nsyms, stroff, strsize = symtab
            strtab = self.data[stroff:stroff + strsize]
            for i in range(nsyms):
                e = symoff + i * 16
                strx, n_type, n_sect, n_desc, value = struct.unpack_from("<IBBHQ", self.data, e)
                end = strtab.find(b"\0", strx)
                name = strtab[strx:end].decode("utf-8", "replace")
                self.symbols.append((name, n_type, n_sect, n_desc, value))
                if value and name:
                    self.sym_by_addr.setdefault(value, name)

        if chained:
            self._parse_chained(*chained)

    def _parse_chained(self, dataoff, datasize):
        d = self.data
        base = dataoff
        (fixups_version, starts_offset, imports_offset, symbols_offset,
         imports_count, imports_format, symbols_format) = struct.unpack_from("<IIIIIII", d, base)
        sym_base = base + symbols_offset
        fmt_size = 4 if imports_format == 1 else 8
        for i in range(imports_count):
            e = base + imports_offset + i * fmt_size
            if imports_format == 1:
                raw = struct.unpack_from("<I", d, e)[0]
                name_off = raw >> 9
            elif imports_format == 2:
                raw = struct.unpack_from("<Q", d, e)[0]
                name_off = (raw >> 32) & 0xFFFFFFFF
            else:
                raw = struct.unpack_from("<Q", d, e)[0]
                name_off = (raw >> 32) & 0xFFFFFFFF
            end = d.find(b"\0", sym_base + name_off)
            self.imports.append(d[sym_base + name_off:end].decode("utf-8", "replace"))

        starts = base + starts_offset
        seg_count = struct.unpack_from("<I", d, starts)[0]
        seg_offsets = struct.unpack_from(f"<{seg_count}I", d, starts + 4)
        for si, so in enumerate(seg_offsets):
            if so == 0 or si >= len(self.segments):
                continue
            seg = self.segments[si]
            seginfo = starts + so
            (size, page_size, pointer_format, segment_offset,
             max_valid_pointer, page_count) = struct.unpack_from("<IHHQIH", d, seginfo)
            page_start = struct.unpack_from(f"<{page_count}H", d, seginfo + 22)
            for p in range(page_count):
                start = page_start[p]
                if start == 0xFFFF:
                    continue
                if start & 0x8000:
                    # multi-start: chain of u16 offsets
                    overflow = seginfo + 22 + 2 * page_count
                    idx = start & 0x7FFF
                    while True:
                        s = struct.unpack_from("<H", d, seginfo + 22 + 2 * idx)[0]
                        self._walk(d, seg, page_size, pointer_format,
                                   segment_offset + p * page_size + s)
                        nxt = struct.unpack_from("<H", d, seginfo + 22 + 2 * (idx + 1))[0]
                        if nxt == 0xFFFF:
                            break
                        idx += 1
                    continue
                self._walk(d, seg, page_size, pointer_format,
                           segment_offset + p * page_size + start, seginfo + 22 + 2 * page_count, d)

    def _walk(self, d, seg, page_size, pointer_format, vslot, _extra=None, _d=None):
        # vslot is a VM offset from the image base, not from the segment start
        image_base = self.segments[0]["vmaddr"]
        for s in self.segments:
            if s["name"] == "__TEXT":
                image_base = s["vmaddr"]
                break
        seg_off = seg["vmaddr"] - image_base
        stride = 8 if pointer_format in (1, 7, 9, 10, 12) else 4
        for _ in range(8192):
            delta = vslot - seg_off
            if delta < 0 or delta >= seg["filesize"]:
                return
            foff = seg["fileoff"] + delta
            if foff < 0 or foff + 8 > len(d):
                return
            raw = struct.unpack_from("<Q", d, foff)[0]
            if pointer_format in (1, 9, 12):
                is_bind = (raw >> 62) & 1
                nxt = (raw >> 51) & 0x7FF
                if is_bind:
                    ordinal = raw & 0xFFFF
                    if ordinal < len(self.imports):
                        self.bind_slots[image_base + vslot] = self.imports[ordinal]
            elif pointer_format in (2, 6):
                is_bind = (raw >> 63) & 1
                nxt = (raw >> 51) & 0xFFF
                if is_bind:
                    ordinal = raw & 0xFFFFFF
                    if ordinal < len(self.imports):
                        self.bind_slots[image_base + vslot] = self.imports[ordinal]
            else:
                return
            if nxt == 0:
                return
            vslot += nxt * stride

    # ---------- lookups ----------
    def vm_to_off(self, addr):
        for s in self.segments:
            if s["vmaddr"] <= addr < s["vmaddr"] + s["vmsize"]:
                delta = addr - s["vmaddr"]
                if delta < s["filesize"]:
                    return s["fileoff"] + delta
        return None

    def read(self, addr, n):
        o = self.vm_to_off(addr)
        return None if o is None else self.data[o:o + n]

    def section_of(self, addr):
        for s in self.sections:
            if s["addr"] <= addr < s["addr"] + s["size"]:
                return f"{s['seg']},{s['name']}"
        return None

    def symbol_at(self, addr):
        if addr in self.sym_by_addr:
            return self.sym_by_addr[addr]
        best = None
        for a, n in self.sym_by_addr.items():
            if a <= addr and (best is None or a > best[0]):
                best = (a, n)
        if best and addr - best[0] < 0x2000:
            return f"{best[1]}+0x{addr - best[0]:x}"
        return None

    def stub_name(self, stub_addr):
        """Resolve a stub: symbol if present, else decode and follow the bind."""
        if stub_addr in self.sym_by_addr:
            return self.sym_by_addr[stub_addr]
        code = self.read(stub_addr, 16)
        if not code or len(code) < 8:
            return None
        i0, i1 = struct.unpack_from("<II", code, 0)
        i2 = struct.unpack_from("<I", code, 8)[0] if len(code) >= 12 else 0
        if (i0 & 0x9F000000) != 0x90000000:      # adrp
            return None
        rd0 = i0 & 0x1F
        immlo = (i0 >> 29) & 0x3
        immhi = (i0 >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= 1 << 21
        page_delta = imm << 12
        page = (stub_addr & ~0xFFF) + page_delta
        slot = None
        if (i1 & 0x7F800000) == 0x11000000 and (i1 & 0x1F) == rd0 and ((i1 >> 5) & 0x1F) == rd0:
            imm12 = (i1 >> 10) & 0xFFF
            shift = (i1 >> 22) & 0x3
            slot = page + (imm12 << (12 * shift))
        elif (i1 & 0xFFC00000) == 0xF9400000 and ((i1 >> 5) & 0x1F) == rd0:
            slot = page + (((i1 >> 10) & 0xFFF) * 8)
        elif (i2 & 0xFFC00000) == 0xF9400000 and ((i2 >> 5) & 0x1F) == rd0:
            slot = page + (((i2 >> 10) & 0xFFF) * 8)
        if slot is None:
            return None
        rawb = self.read(slot, 8)
        if rawb:
            raw = struct.unpack("<Q", rawb)[0]
            if (raw >> 62) & 1:                 # arm64e bind
                ordinal = raw & 0xFFFF
                if ordinal < len(self.imports):
                    return self.imports[ordinal]
            if (raw >> 63) & 1:                 # dyld_chained_ptr_64 bind
                ordinal = raw & 0xFFFFFF
                if ordinal < len(self.imports):
                    return self.imports[ordinal]
            cand = self.symbol_at(raw & 0xFFFFFFFFF)
            if cand:
                return cand
        name = self.bind_slots.get(slot)
        return name


def disasm(m, start, count=400):
    code = m.read(start, count * 4)
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    out = []
    for insn in md.disasm(code, start):
        out.append((insn.address, insn.mnemonic, insn.op_str, insn.bytes.hex()))
        if insn.mnemonic == "ret" or insn.mnemonic == "retab":
            out.append((insn.address + 4, "---", "", ""))
            break
    return out


BRANCH = ("bl", "b", "cbz", "cbnz", "tbz", "tbnz")


def fmt(m, rows):
    lines = []
    for addr, mn, ops, byt in rows:
        if mn == "---":
            lines.append("")
            continue
        ann = ""
        if mn in BRANCH:
            tgt = None
            if ops.startswith("#0x"):
                try:
                    tgt = int(ops.split(",")[-1].lstrip("#"), 16) if "," in ops else int(ops.lstrip("#"), 16)
                except ValueError:
                    tgt = None
            if tgt:
                if m.section_of(tgt) == "__TEXT,__stubs" or m.section_of(tgt) == "__TEXT,__auth_stubs":
                    nm = m.stub_name(tgt)
                    ann = f"   ; -> {nm}" if nm else f"   ; -> stub {tgt:#x}?"
                else:
                    nm = m.symbol_at(tgt)
                    if nm:
                        ann = f"   ; -> {nm}"
        lines.append(f"{addr:#012x}  {byt:<10} {mn:<8} {ops}{ann}")
    return "\n".join(lines)


def find(m, pattern):
    hits = [(v, n) for (n, t, s, d, v) in m.symbols if pattern.lower() in n.lower()]
    hits.sort()
    return hits


def main(argv):
    if len(argv) < 3:
        print(__doc__)
        return 1
    m = MachO(argv[1])
    cmd = argv[2]
    if cmd == "sym":
        for v, n in find(m, argv[3]):
            print(f"{v:#012x}  {n}")
    elif cmd == "dis":
        start = int(argv[3], 16)
        n = int(argv[4]) if len(argv) > 4 else 300
        print(f"; section={m.section_of(start)}")
        print(fmt(m, disasm(m, start, n)))
    elif cmd == "func":
        hits = find(m, argv[3])
        if not hits:
            print("no symbol match")
            return 2
        n = int(argv[4]) if len(argv) > 4 else 400
        for v, name in hits:
            print(f"\n; ==== {name} @ {v:#x}  section={m.section_of(v)}")
            print(fmt(m, disasm(m, v, n)))
    elif cmd == "stub":
        print(m.stub_name(int(argv[3], 16)))
    elif cmd == "imports":
        for i, n in enumerate(m.imports):
            print(f"{i:4d}  {n}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
