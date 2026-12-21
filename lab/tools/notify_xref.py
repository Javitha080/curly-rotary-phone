"""Which Darwin-notification name does a binary set/check state on?

lockdownd's string table names three:

    com.apple.purplebuddy.SetupStateChanged
    com.apple.purplebuddy.backup_state
    com.apple.PurpleBuddy

and it imports _notify_set_state / _notify_post / _notify_register_check.
Strings alone do not say which name pairs with which call.  This resolves the
import stubs via dyld bind info, finds every BL to them, and dumps the
ADRP+ADD string operands in each call window -- so the name actually passed is
visible.

Usage:
    python lab\\tools\\notify_xref.py <binary> [--pat notify]
"""
from __future__ import annotations

import argparse
import pathlib
import struct
import sys

import lief
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

MH_MAGIC_64 = 0xFEEDFACF
LC_SEGMENT_64 = 0x19
LC_SYMTAB = 0x2
LC_DYSYMTAB = 0xB
LC_DYLD_INFO_ONLY = 0x8000_0022
LC_DYLD_EXPORTS_TRIE = 0x8000_0033

BIND_OPCODE_DONE = 0x00
BIND_OPCODE_SET_DYLIB_ORDINAL_IMM = 0x10
BIND_OPCODE_SET_DYLIB_ORDINAL_ULEB = 0x20
BIND_OPCODE_SET_SYMBOL_TRAILING_FLAGS_IMM = 0x30
BIND_OPCODE_SET_TYPE_IMM = 0x40
BIND_OPCODE_SET_ADDEND_SLEB = 0x50
BIND_OPCODE_SET_SEGMENT_AND_OFFSET_ULEB = 0x60
BIND_OPCODE_ADD_ADDR_ULEB = 0x70
BIND_OPCODE_DO_BIND = 0x80
BIND_OPCODE_DO_BIND_ADD_ADDR_ULEB = 0x90
BIND_OPCODE_DO_BIND_ADD_ADDR_IMM_SCALED = 0xA0
BIND_OPCODE_DO_BIND_ULEB_TIMES_SKIPPING_ULEB = 0xB0


def uleb(buf: bytes, i: int) -> tuple[int, int]:
    r = s = 0
    while True:
        b = buf[i]
        i += 1
        r |= (b & 0x7F) << s
        s += 7
        if not (b & 0x80):
            return r, i


def sleb(buf: bytes, i: int) -> tuple[int, int]:
    r = s = 0
    while True:
        b = buf[i]
        i += 1
        r |= (b & 0x7F) << s
        s += 7
        if not (b & 0x80):
            if b & 0x40:
                r -= 1 << s
            return r, i


def stub_bindings(path: pathlib.Path) -> dict[int, str]:
    """va -> imported symbol name, from dyld bind opcodes."""
    raw = path.read_bytes()
    ncmds = struct.unpack_from("<I", raw, 16)[0]
    off = 32
    segs: list[tuple[str, int, int, int]] = []   # name, vmaddr, fileoff, size
    bind_off = bind_sz = 0
    for _ in range(ncmds):
        cmd, size = struct.unpack_from("<II", raw, off)
        if cmd == LC_SEGMENT_64:
            name = raw[off + 8:off + 24].split(b"\0", 1)[0].decode()
            vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", raw, off + 24)
            nsects = struct.unpack_from("<I", raw, off + 64)[0]
            segs.append((name, vmaddr, fileoff, filesize))
            so = off + 72
            for _s in range(nsects):
                sname = raw[so:so + 16].split(b"\0", 1)[0].decode()
                segname = raw[so + 16:so + 32].split(b"\0", 1)[0].decode()
                addr, sz = struct.unpack_from("<QQ", raw, so + 32)
                segs.append((f"{segname},{sname}", addr, 0, sz))
                so += 80
        elif cmd == LC_DYLD_INFO_ONLY:
            bind_off, bind_sz = struct.unpack_from("<II", raw, off + 8)
        off += size

    if not bind_off:
        return {}

    def va2off(va: int) -> int | None:
        for name, vmaddr, fileoff, _sz in segs:
            if name.startswith("__") and "," not in name and vmaddr <= va:
                # need segment size; recompute
                pass
        return None

    # segment lookup with proper sizes
    seg_list = []
    off = 32
    for _ in range(ncmds):
        cmd, size = struct.unpack_from("<II", raw, off)
        if cmd == LC_SEGMENT_64:
            name = raw[off + 8:off + 24].split(b"\0", 1)[0].decode()
            vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", raw, off + 24)
            seg_list.append((name, vmaddr, vmsize, fileoff))
        off += size

    def v2o(va: int) -> int | None:
        for name, vmaddr, vmsize, fileoff in seg_list:
            if vmaddr <= va < vmaddr + vmsize:
                return fileoff + (va - vmaddr)
        return None

    blob = raw[bind_off:bind_off + bind_sz]
    out: dict[int, str] = {}
    i = 0
    seg_idx = seg_off = 0
    sym = ""
    while i < len(blob):
        op = blob[i]
        i += 1
        ext = op & 0xF0
        imm = op & 0x0F
        if op == BIND_OPCODE_DONE:
            continue
        if ext == BIND_OPCODE_SET_DYLIB_ORDINAL_IMM:
            continue
        if ext == BIND_OPCODE_SET_DYLIB_ORDINAL_ULEB:
            _, i = uleb(blob, i)
        elif ext == BIND_OPCODE_SET_SYMBOL_TRAILING_FLAGS_IMM:
            end = blob.index(b"\0", i)
            sym = blob[i:end].decode(errors="replace")
            i = end + 1
        elif ext == BIND_OPCODE_SET_TYPE_IMM:
            continue
        elif ext == BIND_OPCODE_SET_ADDEND_SLEB:
            _, i = sleb(blob, i)
        elif ext == BIND_OPCODE_SET_SEGMENT_AND_OFFSET_ULEB:
            seg_idx = imm
            seg_off, i = uleb(blob, i)
        elif ext == BIND_OPCODE_ADD_ADDR_ULEB:
            seg_off, i = uleb(blob, i)
        elif ext == BIND_OPCODE_DO_BIND:
            pass
        elif ext == BIND_OPCODE_DO_BIND_ADD_ADDR_ULEB:
            _, i = uleb(blob, i)
        elif ext == BIND_OPCODE_DO_BIND_ADD_ADDR_IMM_SCALED:
            pass
        elif ext == BIND_OPCODE_DO_BIND_ULEB_TIMES_SKIPPING_ULEB:
            _, i = uleb(blob, i)
            _, i = uleb(blob, i)
        else:
            break
        if ext in (BIND_OPCODE_DO_BIND, BIND_OPCODE_DO_BIND_ADD_ADDR_ULEB,
                   BIND_OPCODE_DO_BIND_ADD_ADDR_IMM_SCALED,
                   BIND_OPCODE_DO_BIND_ULEB_TIMES_SKIPPING_ULEB):
            if 0 <= seg_idx < len(seg_list):
                name, vmaddr, _vmsize, _fo = seg_list[seg_idx]
                out[vmaddr + seg_off] = sym
            if ext == BIND_OPCODE_DO_BIND_ADD_ADDR_ULEB:
                seg_off += 8
            elif ext == BIND_OPCODE_DO_BIND_ADD_ADDR_IMM_SCALED:
                seg_off += imm * 8
            elif ext == BIND_OPCODE_DO_BIND_ULEB_TIMES_SKIPPING_ULEB:
                pass
            else:
                seg_off += 8
    return out


def cstr(raw: bytes, off: int) -> str:
    if off < 0 or off >= len(raw):
        return ""
    end = raw.find(b"\0", off)
    if end < 0:
        end = min(len(raw), off + 120)
    return raw[off:end].decode(errors="replace")


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("binary")
    ap.add_argument("--pat", default="notify")
    ap.add_argument("--win", type=int, default=24)
    a = ap.parse_args()

    path = pathlib.Path(a.binary)
    raw = path.read_bytes()
    binds = stub_bindings(path)
    print(f"== {path.name}: {len(binds)} bind entries ==")

    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = False

    # __text range
    bin_ = lief.parse(str(path))
    text = bin_.get_section("__text")
    text_va, text_sz = int(text.virtual_address), int(text.size)
    text_off = int(text.offset)

    hits = [(va, name) for va, name in sorted(binds.items())
            if a.pat.lower() in name.lower()]
    if not hits:
        print("no import matching", a.pat)
        return 1

    # stubs are thin: find the real function VA each stub jumps to
    stub_sec = bin_.get_section("__stubs")
    stub_va = int(stub_sec.virtual_address)
    stub_off = int(stub_sec.offset)

    for va, name in hits:
        print(f"\n### {name}  stub@0x{va:x}")

    # scan __text for BL to any matching stub
    code = raw[text_off:text_off + text_sz]
    insns = list(md.disasm(code, text_va))
    by_addr = {i.address: i for i in insns}

    for va, name in hits:
        for i in insns:
            if i.mnemonic != "bl":
                continue
            dest = int(i.op_str, 16)
            if dest != va:
                continue
            # walk back a window collecting adrp/add/ldr string refs
            idx = insns.index(i)
            window = insns[max(0, idx - a.win): idx + 1]
            refs: list[str] = []
            reg_val: dict[str, int] = {}
            for w in window:
                t = w.op_str
                if w.mnemonic == "adrp":
                    try:
                        rd, imm = t.split(", ")
                        reg_val[rd] = int(imm, 0)
                    except Exception:  # noqa: BLE001
                        pass
                elif w.mnemonic == "add" and w.op_str.count(",") == 2:
                    try:
                        rd, rs, imm = t.split(", ")
                        if rs in reg_val and imm.startswith("#"):
                            reg_val[rd] = reg_val[rs] + int(imm[1:], 0)
                    except Exception:  # noqa: BLE001
                        pass
                elif w.mnemonic in ("ldr",) and "=" in t:
                    try:
                        rd, rhs = t.split(", ")
                        if "#" in rhs and rhs.split("#")[1].rstrip("]").isdigit():
                            pass
                    except Exception:  # noqa: BLE001
                        pass
            # resolve adrp+add pairs to cstrings
            resolved = []
            for r, v in reg_val.items():
                o = None
                for name_, vmaddr, vmsize, fileoff in [(s.name, int(s.virtual_address),
                                                        int(s.size), int(s.offset))
                                                       for s in bin_.segments]:
                    if vmaddr <= v < vmaddr + int(s.size) if False else False:
                        pass
                resolved.append((r, v))
            # simpler: use lief sections
            out_refs = []
            for r, v in reg_val.items():
                for sec in bin_.sections:
                    sva, ssz, soff = int(sec.virtual_address), int(sec.size), int(sec.offset)
                    if sva <= v < sva + ssz:
                        s = cstr(raw, soff + (v - sva))
                        if s and len(s) >= 4:
                            out_refs.append(s)
                        break
            print(f"  call @0x{i.address:x} -> {name}")
            for s in dict.fromkeys(out_refs):
                print(f"      str: {s[:160]}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
