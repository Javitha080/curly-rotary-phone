"""Resolve an import stub address to its dyld symbol name.

Supports LC_DYLD_INFO(_ONLY) bind opcodes and LC_DYLD_CHAINED_FIXUPS.
Usage: python lab/tools/resolve_import.py <va> [<va> ...]
"""
from __future__ import annotations

import struct
import sys

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
RAW = open(BIN, "rb").read()

ncmds = struct.unpack_from("<I", RAW, 16)[0]
off = 32
cmds = {}
for _ in range(ncmds):
    cmd, sz = struct.unpack_from("<II", RAW, off)
    cmds.setdefault(cmd, off)
    off += sz

# --- segments for VA<->file offset -------------------------------------
segments = []
o = 32
for _ in range(ncmds):
    cmd, sz = struct.unpack_from("<II", RAW, o)
    if cmd == 0x19:
        segname = RAW[o + 8:o + 24].split(b"\x00")[0].decode()
        vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", RAW, o + 24)
        segments.append((segname, vmaddr, vmsize, fileoff, filesize))
    o += sz


def va2off(va: int) -> int | None:
    for _n, vm, vs, fo, fs in segments:
        if vm <= va < vm + fs:
            return fo + (va - vm)
    return None


def off2va(fo: int) -> int | None:
    for _n, vm, vs, fileoff, filesize in segments:
        if fileoff <= fo < fileoff + filesize:
            return vm + (fo - fileoff)
    return None


# --- LC_DYLD_INFO bind opcodes -----------------------------------------
def parse_bind() -> dict[int, str] | None:
    key = 0x22 if 0x22 in cmds else 0x80000022
    if key not in cmds:
        return None
    o = cmds[key]
    _, _, off_r, sz_r, off_l, sz_l, off_e, sz_e, off_o, sz_o = struct.unpack_from(
        "<IIIIIIIIII", RAW, o + 8
    )
    if not sz_l:
        return None
    data = RAW[off_l:off_l + sz_l]
    # dyld bind opcodes
    BIND_OP_DONE = 0x00
    SET_DYLIB_ORDINAL_ULEB = 0x01
    SET_DYLIB_ORDINAL_IMM = 0x02
    SET_SYMBOL_TRAILING_FLAGS_IMM = 0x03
    SET_ADDEND_SLEB = 0x04
    SET_SEGMENT_AND_OFFSET_ULEB = 0x05
    ADD_ADDR_ULEB = 0x06
    DO_BIND = 0x07
    DO_BIND_ADD_ADDR_ULEB = 0x08
    DO_BIND_ADD_ADDR_IMM_SCALED = 0x09
    DO_BIND_ULEB_TIMES_SKIPPING_ULEB = 0x0A

    def uleb(p: int) -> tuple[int, int]:
        r = s = 0
        while True:
            b = data[p]
            p += 1
            r |= (b & 0x7F) << s
            s += 7
            if not b & 0x80:
                return r, p

    def sleb(p: int) -> tuple[int, int]:
        r = s = 0
        while True:
            b = data[p]
            p += 1
            r |= (b & 0x7F) << s
            s += 7
            if not b & 0x80:
                if b & 0x40:
                    r -= 1 << s
                return r, p

    p = 0
    seg_idx = seg_off = 0
    ordinal = 0
    symbol = ""
    out: dict[int, str] = {}
    while p < len(data):
        op = data[p]
        p += 1
        imm = op & 0xF0
        op &= 0x0F
        if op == BIND_OP_DONE:
            if imm:  # DONE + trailing immediates for ordinal bind
                break
            continue
        if op == SET_DYLIB_ORDINAL_ULEB:
            ordinal, p = uleb(p)
        elif op == SET_DYLIB_ORDINAL_IMM:
            ordinal = imm >> 4
        elif op == SET_SYMBOL_TRAILING_FLAGS_IMM:
            e = data.index(b"\x00", p)
            symbol = data[p:e].decode("utf-8", "replace")
            p = e + 1
        elif op == SET_ADDEND_SLEB:
            _, p = sleb(p)
        elif op == SET_SEGMENT_AND_OFFSET_ULEB:
            seg_idx = imm >> 4
            seg_off, p = uleb(p)
            if seg_idx < len(segments):
                seg_off += segments[seg_idx][3]  # fileoff
        elif op == ADD_ADDR_ULEB:
            a, p = uleb(p)
            seg_off += a
        elif op == DO_BIND:
            if symbol:
                out[seg_off] = symbol
            seg_off += 8
        elif op == DO_BIND_ADD_ADDR_ULEB:
            if symbol:
                out[seg_off] = symbol
            a, p = uleb(p)
            seg_off += 8 + a
        elif op == DO_BIND_ADD_ADDR_IMM_SCALED:
            if symbol:
                out[seg_off] = symbol
            seg_off += 8 + (imm >> 4) * 8
        elif op == DO_BIND_ULEB_TIMES_SKIPPING_ULEB:
            cnt, p = uleb(p)
            skip, p = uleb(p)
            for _ in range(cnt):
                if symbol:
                    out[seg_off] = symbol
                seg_off += 8 + skip
        else:
            break
    return out


# --- LC_DYLD_CHAINED_FIXUPS --------------------------------------------
def parse_chained() -> dict[int, str] | None:
    key = 0x80000034
    if key not in cmds:
        return None
    o = cmds[key]
    data_off, data_size = struct.unpack_from("<II", RAW, o + 8)
    hdr = RAW[data_off:data_off + data_size]
    (ver, starts_off, imports_off, symbols_off,
     imports_count, imports_format, symbols_format) = struct.unpack_from("<IIIIIII", hdr, 0)

    def uleb(buf: bytes, p: int) -> tuple[int, int]:
        r = s = 0
        while True:
            b = buf[p]
            p += 1
            r |= (b & 0x7F) << s
            s += 7
            if not b & 0x80:
                return r, p

    # imports table
    imports: list[str] = []
    p = imports_off
    for _ in range(imports_count):
        if imports_format == 1:  # dyld_chained_import {lib:8, weak:1, name:23}
            w = struct.unpack_from("<I", hdr, p)[0]
            p += 4
            name_off = w >> 9
        elif imports_format == 2:  # import2 {lib:16, weak:1, name:47}
            w = struct.unpack_from("<Q", hdr, p)[0]
            p += 8
            name_off = w >> 17
        elif imports_format == 3:  # import3 {lib:16, weak:1, name:31} + addend
            w = struct.unpack_from("<Q", hdr, p)[0]
            p += 8
            name_off = w >> 17
        else:
            return None
        e = hdr.index(b"\x00", symbols_off + name_off)
        imports.append(hdr[symbols_off + name_off:e].decode("utf-8", "replace"))

    out: dict[int, str] = {}
    (seg_count,) = struct.unpack_from("<I", hdr, starts_off)
    seg_info_offs = struct.unpack_from(f"<{seg_count}I", hdr, starts_off + 4)
    for si, sio in enumerate(seg_info_offs):
        if sio == 0:
            continue
        base = starts_off + sio
        size, page_size, pointer_format, _tres, page_count = struct.unpack_from(
            "<HHHHH", hdr, base
        )
        if pointer_format not in (1, 2, 6, 7, 8, 9, 10, 12):
            continue
        page_starts = struct.unpack_from(f"<{page_count}H", hdr, base + 10)
        seg_vm = segments[si][1]
        seg_fo = segments[si][3]
        for pg, ps in enumerate(page_starts):
            if ps == 0:
                continue
            if ps & 0x8000:  # overflow page -> skip for simplicity
                continue
            addr = seg_fo + pg * page_size + ps
            while True:
                if addr + 8 > len(RAW):
                    break
                raw = struct.unpack_from("<Q", RAW, addr)[0]
                if pointer_format in (1, 2, 6):  # arm64e
                    bind = (raw >> 63) & 1
                    auth = (raw >> 62) & 1
                    nxt = (raw >> 51) & 0x7FF
                    if bind and not auth:
                        ordinal = raw & 0xFFFFFF
                    elif bind and auth:
                        ordinal = raw & 0xFFFFFF
                    else:
                        ordinal = None
                    if ordinal is not None and ordinal < len(imports):
                        out[seg_vm + (addr - seg_fo)] = imports[ordinal]
                elif pointer_format in (7, 8):  # 64-bit
                    bind = (raw >> 63) & 1
                    nxt = (raw >> 40) & 0xFFFFFF
                    if bind:
                        ordinal = (raw >> 0) & 0xFFFFFF
                        if ordinal < len(imports):
                            out[seg_vm + (addr - seg_fo)] = imports[ordinal]
                else:
                    break
                if nxt == 0:
                    break
                addr += nxt * 8
    return out


def main() -> int:
    table = parse_bind() or {}
    if not table:
        table = parse_chained() or {}
    print(f"resolved {len(table)} bind slots")
    for a in sys.argv[1:]:
        va = int(a, 16)
        # stub -> ldr x16,[x16,#off] target: just search table near va
        hit = table.get(va)
        if hit:
            print(f"  {va:#x} -> {hit}")
            continue
        # try: find nearest bind slot at or before va in same page
        cand = [k for k in table if abs(k - va) < 0x10000]
        cand.sort(key=lambda k: abs(k - va))
        print(f"  {va:#x} -> nearest: " + ", ".join(f"{k:#x}={table[k]}" for k in cand[:4]))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
