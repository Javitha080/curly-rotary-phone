"""Resolve arm64e __auth_stubs -> imported symbol via chained fixups.

Outputs a JSON map {stub_va: symbol} and can annotate a disassembly file.
"""
from __future__ import annotations

import json
import pathlib
import struct
import sys

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)
TEXT_OFF, TEXT_VA = 0x1780, 0x100001780
AUTH_STUBS_VA, AUTH_STUBS_SIZE = 0x10034E1FC, 0x12F0
AUTH_GOT_VA, AUTH_GOT_SIZE = 0x1003FA6B0, 0x988


def load(path: pathlib.Path = BIN):
    b = path.read_bytes()
    ncmds = struct.unpack_from("<I", b, 16)[0]
    off = 32
    info = {"dylibs": [], "fixups": None, "segs": []}
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<II", b, off)
        if cmd == 0x19:
            seg = b[off + 8 : off + 24].rstrip(b"\x00").decode()
            vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", b, off + 24)
            info["segs"].append((seg, vmaddr, fileoff, filesize))
        elif cmd == 0x80000034:
            dataoff, datasize = struct.unpack_from("<II", b, off + 8)
            info["fixups"] = (dataoff, datasize)
        elif cmd == 0xC:
            nameoff = struct.unpack_from("<I", b, off + 8)[0]
            info["dylibs"].append(b[off + nameoff : off + cmdsize].split(b"\x00")[0].decode())
        off += cmdsize
    return b, info


def parse_imports(b: bytes, dataoff: int) -> list[str]:
    fixups_version, starts_offset, imports_offset, symbols_offset, imports_count, imports_format, symbols_format = (
        struct.unpack_from("<IIIIIII", b, dataoff)
    )
    pool = b[dataoff + symbols_offset :]
    if symbols_format == 1:
        import zlib

        pool = zlib.decompress(pool)
    names = []
    for i in range(imports_count):
        if imports_format == 1:
            v = struct.unpack_from("<I", b, dataoff + imports_offset + i * 4)[0]
            lib_ord = v & 0xFF
            weak = (v >> 8) & 1
            name_off = v >> 9
        elif imports_format == 2:
            v = struct.unpack_from("<Q", b, dataoff + imports_offset + i * 8)[0]
            lib_ord = v & 0xFF
            weak = (v >> 8) & 1
            name_off = v >> 9
        else:
            lib_ord = -1
            name_off = 0
        end = pool.find(b"\x00", name_off)
        name = pool[name_off:end].decode("utf-8", "replace")
        names.append(name)
    return names


def decode_got(b: bytes, info, names: list[str]) -> dict[int, str]:
    out = {}
    # map segment VAs to file offsets
    segmap = {va: (off, size, name) for name, va, off, size in info["segs"]}
    for va, size, label in (
        (AUTH_GOT_VA, AUTH_GOT_SIZE, "__auth_got"),
        (0x1003FB038, 0x4B8, "__got"),
    ):
        seg = next((s for s in info["segs"] if s[1] <= va < s[1] + s[3]), None)
        if not seg:
            continue
        _n, segva, segoff, _sz = seg
        foff = segoff + (va - segva)
        for i in range(0, size, 8):
            v = struct.unpack_from("<Q", b, foff + i)[0]
            bind = (v >> 62) & 1
            auth = (v >> 63) & 1
            if bind:
                ordinal = v & 0xFFFF
                if ordinal < len(names):
                    out[va + i] = names[ordinal]
    return out


def stub_map(b: bytes, got: dict[int, str]) -> dict[int, str]:
    out = {}
    off = TEXT_OFF + (AUTH_STUBS_VA - TEXT_VA)
    for i in range(0, AUTH_STUBS_SIZE, 4):
        pc = AUTH_STUBS_VA + i
        w0, w1, w2, w3 = struct.unpack_from("<IIII", b, off + i)
        # adrp x17
        if (w0 & 0x9F00001F) != 0x90000011:
            continue
        immlo = (w0 >> 29) & 3
        immhi = (w0 >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= 1 << 21
        page = (pc & ~0xFFF) + (imm << 12)
        if (w1 & 0xFF80001F) != 0x91000011:  # add x17, x17, #imm
            continue
        tgt = page + ((w1 >> 10) & 0xFFF)
        if (w2 & 0xFFC0001F) != 0xF9400010:  # ldr x16, [x17]
            continue
        if tgt in got:
            out[pc] = got[tgt]
    return out


def main():
    b, info = load()
    names = parse_imports(b, info["fixups"][0])
    got = decode_got(b, info, names)
    stubs = stub_map(b, got)
    pathlib.Path("lab/disasm/auth_stubs.json").write_text(json.dumps({hex(k): v for k, v in stubs.items()}, indent=1))
    print(f"imports={len(names)} got_entries={len(got)} stubs_resolved={len(stubs)}")
    for k in sorted(stubs)[:40]:
        print(f"  {k:#x} {stubs[k]}")
    # sanity: names of interest
    for n in names:
        if any(s in n for s in ("SecKey", "SecCertificate", "SecTrust", "SecPolicy", "CMS", "X509")):
            print("IMPORT", n)


if __name__ == "__main__":
    main()
