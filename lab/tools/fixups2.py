#!/usr/bin/env python3
"""Per-binary dyld chained-fixups resolver (arm64e Mach-O).

Same decoding as fixups.py but bound to an explicit file, so multiple builds
can be analysed in one process.
"""
from __future__ import annotations

import struct

LC_SEGMENT_64 = 0x19
LC_DYLD_CHAINED_FIXUPS = 0x80000034


class Fixups:
    def __init__(self, path: str):
        self.path = path
        with open(path, "rb") as f:
            self.raw = f.read()
        raw = self.raw
        ncmds = struct.unpack_from("<I", raw, 16)[0]
        self.segs: list[tuple[str, int, int, int, int]] = []
        chain = None
        off = 32
        for _ in range(ncmds):
            cmd, sz = struct.unpack_from("<II", raw, off)
            if cmd == LC_SEGMENT_64:
                nm = raw[off + 8:off + 24].split(b"\x00")[0].decode()
                vm, vs, fo, fs = struct.unpack_from("<QQQQ", raw, off + 24)
                self.segs.append((nm, vm, vs, fo, fs))
            elif cmd == LC_DYLD_CHAINED_FIXUPS:
                _c, _s, dataoff, datasize = struct.unpack_from("<IIII", raw, off)
                chain = (dataoff, datasize)
            off += sz
        if chain is None:
            raise SystemExit(f"{path}: no LC_DYLD_CHAINED_FIXUPS")
        self.dataoff, _datasize = chain
        (ver, starts_off, imports_off, symbols_off, imports_count, imports_format,
         symbols_format) = struct.unpack_from("<IIIIIII", raw, self.dataoff)
        self.base = self.dataoff
        self.imports = self._imports(imports_off, symbols_off, imports_count, imports_format)
        self.seg_info = self._seg_info(starts_off)
        self._desc_cache: dict[int, str] = {}

    # --- helpers -----------------------------------------------------------
    def va2off(self, va: int) -> int | None:
        for _n, vm, vs, fo, fs in self.segs:
            if vm <= va < vm + vs and va - vm < fs:
                return fo + (va - vm)
        return None

    def _symbol(self, noff: int) -> str:
        p = self.base + self._symbols_off + noff
        e = self.raw.find(b"\x00", p)
        return self.raw[p:e].decode("utf-8", "replace")

    def _imports(self, imports_off, symbols_off, imports_count, imports_format):
        self._symbols_off = symbols_off
        out: dict[int, str] = {}
        for i in range(imports_count):
            if imports_format == 1:
                lo = struct.unpack_from("<I", self.raw, self.base + imports_off + i * 4)[0]
                noff = lo >> 9
            elif imports_format == 2:
                lo = struct.unpack_from("<I", self.raw, self.base + imports_off + i * 8)[0]
                noff = lo >> 9
            else:
                lo = struct.unpack_from("<Q", self.raw, self.base + imports_off + i * 16)[0]
                noff = lo >> 32
            out[i] = self._symbol(noff)
        return out

    def _seg_info(self, starts_off):
        raw = self.raw
        seg_count = struct.unpack_from("<I", raw, self.base + starts_off)[0]
        info: dict[int, dict] = {}
        for i in range(seg_count):
            so = struct.unpack_from("<I", raw, self.base + starts_off + 4 + i * 4)[0]
            if so == 0:
                continue
            p = self.base + starts_off + so
            size, page_size, pointer_format = struct.unpack_from("<IHH", raw, p)
            segment_offset, max_valid = struct.unpack_from("<QI", raw, p + 8)
            page_count = struct.unpack_from("<H", raw, p + 20)[0]
            pages = list(struct.unpack_from("<%dH" % page_count, raw, p + 22))
            segname = ""
            for nm, vm, _vs, fo, _fs in self.segs:
                if fo == segment_offset:
                    segname = nm
            info[i] = dict(segname=segname, segment_offset=segment_offset,
                           page_size=page_size, fmt=pointer_format, pages=pages)
        return info

    @staticmethod
    def _decode_ptr(q: int, fmt: int):
        if fmt in (1, 6, 7, 8, 9, 10, 11, 12):
            auth = (q >> 63) & 1
            bind = (q >> 62) & 1
            nxt = (q >> 51) & 0x7FF
            if bind:
                return ("bind", q & 0xFFFF, nxt)
            if auth:
                target = q & 0xFFFFFFFF
                if target < 0x100000000:
                    target += 0x100000000
                return ("auth", target, nxt)
            target = q & 0x7FFFFFFFFFF
            high8 = (q >> 43) & 0xFF
            target |= high8 << 56
            if target < 0x100000000:
                target += 0x100000000
            return ("rebase", target, nxt)
        if fmt in (2, 3):
            bind = (q >> 63) & 1
            nxt = (q >> 51) & 0xFFF
            if bind:
                return ("bind", q & 0xFFFFFF, nxt)
            target = q & 0xFFFFFFFFF
            high8 = (q >> 36) & 0xFF
            target |= high8 << 56
            if target < 0x100000000:
                target += 0x100000000
            return ("rebase", target, nxt)
        return ("raw", q, 0)

    def iter_fixups(self, segname: str | None = None):
        for _idx, info in self.seg_info.items():
            if segname and info["segname"] != segname:
                continue
            stride = 8 if info["fmt"] in (1, 6, 7, 8, 9, 10, 11, 12) else 4
            for page_i, page_start in enumerate(info["pages"]):
                if page_start == 0xFFFF:
                    continue
                cur = page_start
                while True:
                    va = (0x100000000 + info["segment_offset"] + page_i * info["page_size"] + cur)
                    fo = self.va2off(va)
                    if fo is None:
                        break
                    q = struct.unpack_from("<Q", self.raw, fo)[0]
                    kind, payload, nxt = self._decode_ptr(q, info["fmt"])
                    yield va, kind, payload
                    if nxt == 0:
                        break
                    cur += nxt * stride

    def slot(self, va: int):
        fo = self.va2off(va)
        if fo is None:
            return None
        q = struct.unpack_from("<Q", self.raw, fo)[0]
        fmt = None
        for info in self.seg_info.values():
            seg_start = 0x100000000 + info["segment_offset"]
            if seg_start <= va < seg_start + 0x7FFFFFFFF:
                fmt = info["fmt"]
                break
        if fmt is None:
            return ("raw", q)
        kind, payload, _nxt = self._decode_ptr(q, fmt)
        if kind == "bind":
            return ("bind", self.imports.get(payload, f"import#{payload}"), payload)
        return (kind, payload)

    def cfstring_at(self, va: int) -> str | None:
        fo = self.va2off(va)
        if fo is None:
            return None
        try:
            _isa, _flags, ptr, length = struct.unpack_from("<QQQQ", self.raw, fo)
        except struct.error:
            return None
        if not (0 < length < 4096):
            return None
        cands = [ptr, 0x100000000 + (ptr & 0x7FFFFFFFFFF),
                 ptr & 0xFFFFFFFFF, 0x100000000 + (ptr & 0xFFFFFFFFF),
                 ptr & 0x7FFFFFFFFFF]
        for cand in cands:
            po = self.va2off(cand)
            if po is None:
                continue
            s = self.raw[po:po + length]
            if len(s) == length and all(32 <= c < 127 for c in s):
                return s.decode()
        return None

    def find_cfstrings(self, text: str) -> list[tuple[int, str]]:
        hits = []
        for nm, vm, _vs, fo, fs in self.segs:
            if nm != "__DATA_CONST":
                continue
            p = fo
            end = fo + fs
            while p + 32 <= end:
                _isa, _fl, ptr, ln = struct.unpack_from("<QQQQ", self.raw, p)
                if 0 < ln < 256:
                    s = self.cfstring_at(vm + (p - fo))
                    if s is not None:
                        if text in s:
                            hits.append((vm + (p - fo), s))
                        p += 32
                        continue
                p += 8
        return hits
