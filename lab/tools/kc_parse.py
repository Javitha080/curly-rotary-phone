"""Parse an Apple kernel collection (kernelcache) fileset and hash each kext.

A kernelcache is a Mach-O whose load commands contain LC_FILESET_ENTRY records.
Each record points at an embedded Mach-O header. The embedded Mach-O's segments
include shared tail regions (`__LINKEDIT` and parts of `__DATA` live at fixed
offsets for every kext), so a kext cannot be delimited by max(segment end).
Kext code/data is hashed per section instead, which is what a version diff
needs.

Usage:
    python lab/tools/kc_parse.py <kernelcache> --json out.json
    python lab/tools/kc_parse.py <kernelcache> --list [--filter substr]
    python lab/tools/kc_parse.py <kernelcache> --sections NAME
    python lab/tools/kc_parse.py <kernelcache> --extract NAME
"""
from __future__ import annotations

import hashlib
import json
import pathlib
import struct
import sys

LC_SEGMENT_64 = 0x19
LC_FILESET_ENTRY = 0x80000035
MH_MAGIC_64 = 0xFEEDFACF

# Sections worth hashing for a build diff. `__text` in kexts lives in
# __TEXT_EXEC; __TEXT holds the header, __const, __cstring and stubs.
HASH_SECTIONS = (
    "__TEXT,__text",
    "__TEXT_EXEC,__text",
    "__TEXT_EXEC,__text_exec",
    "__TEXT,__cstring",
    "__TEXT,__const",
    "__TEXT,__oslogstring",
    "__DATA_CONST,__const",
    "__DATA_CONST,__data",
)


def u32(buf: bytes, off: int) -> int:
    return struct.unpack_from("<I", buf, off)[0]


def u64(buf: bytes, off: int) -> int:
    return struct.unpack_from("<Q", buf, off)[0]


def cstr(buf: bytes, off: int, limit: int = 512) -> str:
    end = buf.find(b"\0", off, off + limit)
    if end < 0:
        end = off + limit
    return buf[off:end].decode("utf-8", "replace")


def parse_header(buf: bytes, off: int) -> dict:
    magic, cputype, cpusubtype, filetype, ncmds, sizeofcmds, flags, reserved = (
        struct.unpack_from("<IiiIIIII", buf, off)
    )
    if magic != MH_MAGIC_64:
        raise ValueError(f"not a 64-bit Mach-O at {off:#x}: magic={magic:#x}")
    return {
        "off": off,
        "cputype": cputype,
        "cpusubtype": cpusubtype,
        "filetype": filetype,
        "ncmds": ncmds,
        "sizeofcmds": sizeofcmds,
        "flags": flags,
    }


def iter_commands(buf: bytes, hdr: dict):
    p = hdr["off"] + 32
    for _ in range(hdr["ncmds"]):
        cmd, cmdsize = struct.unpack_from("<II", buf, p)
        if cmdsize < 8 or p + cmdsize > len(buf):
            raise ValueError(f"bad load command at {p:#x}")
        yield cmd, cmdsize, p
        p += cmdsize


def segment_info(buf: bytes, hdr: dict) -> list[dict]:
    segs = []
    for cmd, cmdsize, p in iter_commands(buf, hdr):
        if cmd != LC_SEGMENT_64:
            continue
        segname = cstr(buf, p + 8, 16).rstrip("\0")
        vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", buf, p + 24)
        segs.append({
            "name": segname,
            "vmaddr": vmaddr,
            "vmsize": vmsize,
            "fileoff": fileoff,
            "filesize": filesize,
        })
    return segs


def section_info(buf: bytes, hdr: dict) -> list[dict]:
    out = []
    for cmd, cmdsize, p in iter_commands(buf, hdr):
        if cmd != LC_SEGMENT_64:
            continue
        segname = cstr(buf, p + 8, 16).rstrip("\0")
        nsects = u32(buf, p + 64)
        q = p + 72
        for _ in range(nsects):
            sectname = cstr(buf, q, 16).rstrip("\0")
            addr, size, offset = struct.unpack_from("<QQI", buf, q + 32)
            out.append({
                "segname": segname,
                "sectname": sectname,
                "addr": addr,
                "size": size,
                "offset": offset,
            })
            q += 80
    return out


def parse_kc(path: pathlib.Path) -> tuple[list[dict], dict]:
    buf = path.read_bytes()
    hdr = parse_header(buf, 0)
    raw_entries = []
    for cmd, cmdsize, p in iter_commands(buf, hdr):
        if cmd != LC_FILESET_ENTRY:
            continue
        vmaddr = u64(buf, p + 8)
        fileoff = u64(buf, p + 16)
        name_off = u32(buf, p + 24)
        raw_entries.append((cstr(buf, p + name_off), vmaddr, fileoff))
    raw_entries.sort(key=lambda e: e[2])

    kexts = []
    for idx, (name, vmaddr, fileoff) in enumerate(raw_entries):
        next_off = raw_entries[idx + 1][2] if idx + 1 < len(raw_entries) else len(buf)
        sub = parse_header(buf, fileoff)
        segs = segment_info(buf, sub)
        secs = section_info(buf, sub)
        hashes = {}
        for sec in secs:
            key = f"{sec['segname']},{sec['sectname']}"
            if key in HASH_SECTIONS and sec["size"]:
                hashes[key] = hashlib.sha256(
                    buf[sec["offset"]:sec["offset"] + sec["size"]]
                ).hexdigest()
        # `__TEXT` blob is contiguous from fileoff to the next fileset entry.
        text_span_end = min(next_off, max(
            (s["offset"] + s["size"] for s in secs
             if s["offset"] >= fileoff and s["offset"] < next_off),
            default=fileoff,
        ))
        kexts.append({
            "name": name,
            "vmaddr": vmaddr,
            "fileoff": fileoff,
            "text_end": text_span_end,
            "sections": len(secs),
            "segment_names": [s["name"] for s in segs],
            "hashes": hashes,
            "sha256_text": hashlib.sha256(buf[fileoff:text_span_end]).hexdigest(),
        })
    info = {
        "path": str(path),
        "bytes": len(buf),
        "cputype": hdr["cputype"],
        "cpusubtype": hdr["cpusubtype"],
        "filetype": hdr["filetype"],
        "ncmds": hdr["ncmds"],
        "kexts": len(kexts),
    }
    return kexts, info


def main() -> int:
    args = sys.argv[1:]
    if not args:
        print(__doc__)
        return 2
    path = pathlib.Path(args[0])
    as_json = pathlib.Path(args[args.index("--json") + 1]) if "--json" in args else None
    filt = args[args.index("--filter") + 1].lower() if "--filter" in args else None
    sections_for = args[args.index("--sections") + 1] if "--sections" in args else None
    extract = args[args.index("--extract") + 1] if "--extract" in args else None
    list_mode = "--list" in args
    kexts, info = parse_kc(path)
    print(json.dumps(info, indent=1))
    if list_mode:
        for k in sorted(kexts, key=lambda x: x["name"]):
            if filt and filt not in k["name"].lower():
                continue
            code = k["hashes"].get("__TEXT_EXEC,__text") or k["hashes"].get("__TEXT,__text") or "-"
            print(f"{k['name']:58} {k['fileoff']:#011x} {k['text_end']-k['fileoff']:#8x} {code[:16]}")
    if sections_for:
        raw = path.read_bytes()
        for k in kexts:
            if sections_for.lower() in k["name"].lower():
                hdr = parse_header(raw, k["fileoff"])
                print(f"== {k['name']} @ {k['fileoff']:#x}")
                for sec in section_info(raw, hdr):
                    print(f"   {sec['segname']:18} {sec['sectname']:20} {sec['offset']:#09x} {sec['size']:#08x}")
    if extract:
        raw = path.read_bytes()
        for k in kexts:
            if extract == k["name"] or extract in k["name"]:
                out = path.with_suffix(path.suffix + f".{k['name'].replace('/','_')}")
                out.write_bytes(raw[k["fileoff"]:k["text_end"]])
                print(f"[*] wrote {out} ({k['text_end']-k['fileoff']} bytes, __TEXT blob only)")
                break
        else:
            print(f"[!] no kext matching {extract!r}")
            return 1
    if as_json:
        as_json.write_text(json.dumps({"info": info, "kexts": kexts}, indent=1) + "\n", encoding="utf-8")
        print(f"[*] wrote {as_json}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
