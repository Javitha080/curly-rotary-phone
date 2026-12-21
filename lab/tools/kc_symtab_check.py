"""Check kernelcache symbol tables (24B156 + 24C69) for diff feasibility.

If LC_SYMTAB exists -> symbol-level diff can localize the 3 remote kernel CVE
patches (CVE-2026-132460/132463/132534) directly.
If stripped -> fall back to string-xref localization.

Evidence: lab/logs/kc_symtab_check.txt
"""
from __future__ import annotations

import datetime as dt
import pathlib
import struct

KC_A = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled\kernelcache.24B156.bin")
KC_B = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\ipsw\kernelcache.24C69.macho")
LOG = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\kc_symtab_check.txt")

lines: list[str] = []


def log(s: str = "") -> None:
    print(s, flush=True)
    lines.append(s)
    LOG.write_text("\n".join(lines) + "\n", encoding="utf-8", errors="replace")


def check(name: str, p: pathlib.Path) -> None:
    log(f"== {name}: {p} ==")
    if not p.exists():
        log("  MISSING")
        return
    data = p.read_bytes()
    magic = struct.unpack_from("<I", data, 0)[0]
    log(f"  size={len(data)} magic=0x{magic:x}")
    if magic != 0xFEEDFACF:
        log("  not raw mach-o (maybe still im4p/img4?)")
        return
    ncmds = struct.unpack_from("<I", data, 16)[0]
    off = 32
    symoff = nsyms = stroff = strsize = None
    segs = []
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<II", data, off)
        if cmd == 0x19:  # LC_SEGMENT_64
            segname = data[off + 8 : off + 24].split(b"\x00", 1)[0].decode("ascii", "replace")
            vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", data, off + 24)
            segs.append((segname, hex(vmaddr), hex(fileoff), filesize))
        elif cmd == 2:
            symoff, nsyms, stroff, strsize = struct.unpack_from("<IIII", data, off + 8)
        off += cmdsize
    for s in segs[:12]:
        log(f"  seg {s}")
    if symoff is None:
        log("  NO LC_SYMTAB -> stripped")
        return
    log(f"  LC_SYMTAB symoff=0x{symoff:x} nsyms={nsyms} stroff=0x{stroff:x} strsize={strsize}")
    # sample first N defined text symbols
    shown = 0
    samples = []
    for i in range(nsyms):
        e = symoff + i * 16
        if e + 16 > len(data):
            break
        n_strx, n_type, _s, _d, n_value = struct.unpack_from("<IBBHQ", data, e)
        if n_strx == 0 or n_strx >= strsize or n_value == 0 or (n_type & 0xE0) != 0x0E:
            continue
        end = data.find(b"\x00", stroff + n_strx)
        if end < 0:
            continue
        nm = data[stroff + n_strx : end].decode("ascii", "replace")
        samples.append((nm, hex(n_value)))
        shown += 1
        if shown >= 15:
            break
    for nm, va in samples:
        log(f"    {va}  {nm}")


def main() -> int:
    log(f"kc symtab check {dt.datetime.now().isoformat(timespec='seconds')}")
    check("24B156", KC_A)
    check("24C69", KC_B)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
