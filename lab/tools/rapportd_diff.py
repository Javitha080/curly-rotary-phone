"""rapportd 24B156 (vulnerable) vs 24C69 (patched) differential -> locate CVE-2026-132447.

Channels:
  1. symtab: per-symbol size changes (patched functions change size)
  2. strings: added/removed C strings (new checks / error paths)
  3. 4 KiB block diff: raw changed file offsets (works even if stripped)

Evidence: lab/logs/rapportd_diff.txt
"""
from __future__ import annotations

import datetime as dt
import hashlib
import pathlib
import re
import struct

A_PATH = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled"
    r"\24B156-remote\24B156__iPhone13,2_3\usr\libexec\rapportd"
)
B_PATH = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled"
    r"\27.3-remote\24C69__iPhone13,2_3\usr\libexec\rapportd"
)
LOG = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\rapportd_diff.txt")

lines: list[str] = []


def log(s: str = "") -> None:
    print(s, flush=True)
    lines.append(s)
    LOG.write_text("\n".join(lines) + "\n", encoding="utf-8", errors="replace")


def md5(b: bytes) -> str:
    return hashlib.md5(b).hexdigest()


def parse_symtab(data: bytes) -> dict[str, int]:
    """name -> function size (bytes), from LC_SYMTAB nlist_64."""
    if struct.unpack_from("<I", data, 0)[0] != 0xFEEDFACF:
        raise ValueError("not a 64-bit mach-o")
    ncmds = struct.unpack_from("<I", data, 16)[0]
    off = 32
    symoff = nsyms = stroff = strsize = None
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<II", data, off)
        if cmd == 2:  # LC_SYMTAB
            symoff, nsyms, stroff, strsize = struct.unpack_from("<IIII", data, off + 8)
        off += cmdsize
    if symoff is None or not nsyms:
        return {}
    order: list[tuple[int, int, str]] = []
    for i in range(nsyms):
        e = symoff + i * 16
        n_strx, n_type, _n_sect_d, _desc, n_value = struct.unpack_from("<IBBHQ", data, e)
        if n_strx == 0 or n_strx >= strsize or n_value == 0:
            continue
        if (n_type & 0xE0) != 0x0E:  # N_SECT only (defined in section)
            continue
        end = data.find(b"\x00", stroff + n_strx)
        if end < 0:
            continue
        name = data[stroff + n_strx : end].decode("ascii", "replace")
        sect = data[e + 5]
        order.append((sect, n_value, name))
    order.sort()
    sizes: dict[str, int] = {}
    for i, (sect, val, name) in enumerate(order):
        size = 0
        for j in range(i + 1, len(order)):
            if order[j][0] == sect:
                size = order[j][1] - val
                break
        sizes.setdefault(name, size)
    return sizes


def extract_strings(data: bytes, minlen: int = 6) -> dict[str, int]:
    out: dict[str, int] = {}
    for m in re.finditer(rb"[\x20-\x7e]{%d,}" % minlen, data):
        out.setdefault(m.group().decode("ascii"), m.start())
    return out


def main() -> int:
    log(f"rapportd diff {dt.datetime.now().isoformat(timespec='seconds')}")
    a = A_PATH.read_bytes()
    b = B_PATH.read_bytes()
    log(f"A 24B156 {len(a)} B md5={md5(a)}")
    log(f"B 24C69  {len(b)} B md5={md5(b)}")

    # --- channel 3: block diff (offsets of changed regions) ---
    CH = 4096
    blocks: list[tuple[int, int]] = []  # (a_off, len)
    for off in range(0, min(len(a), len(b)), CH):
        sa = a[off : off + CH]
        sb = b[off : off + CH]
        if sa != sb:
            # trim to exact changed span inside block
            i = 0
            while i < min(len(sa), len(sb)) and sa[i] == sb[i]:
                i += 1
            j = 0
            while j < min(len(sa), len(sb)) - i and sa[len(sa) - 1 - j] == sb[len(sb) - 1 - j]:
                j += 1
            blocks.append((off + i, min(len(sa), len(sb)) - i - j))
    log(f"\n== block diff: {len(blocks)} changed regions (span trimmed) ==")
    for off, ln in blocks:
        log(f"  0x{off:x} +{ln}")

    # --- channel 1: symbol sizes ---
    log("\n== symbol size diff ==")
    try:
        sa_map = parse_symtab(a)
        sb_map = parse_symtab(b)
        log(f"symbols: A={len(sa_map)} B={len(sb_map)}")
        changed = sorted(
            ((n, sa_map[n], sb_map[n]) for n in sa_map.keys() & sb_map.keys() if sa_map[n] != sb_map[n]),
            key=lambda t: -abs(t[2] - t[1]),
        )
        added = sorted(sb_map.keys() - sa_map.keys())
        removed = sorted(sa_map.keys() - sb_map.keys())
        log(f"changed={len(changed)} added={len(added)} removed={len(removed)}")
        for n, x, y in changed:
            log(f"  CHG {n}: {x} -> {y} ({y - x:+d})")
        for n in added:
            log(f"  NEW {n} ({sb_map[n]})")
        for n in removed:
            log(f"  DEL {n} ({sa_map[n]})")
    except Exception as e:
        log(f"symtab FAILED: {type(e).__name__}: {e}")

    # --- channel 2: strings ---
    log("\n== strings diff ==")
    stra = extract_strings(a)
    strb = extract_strings(b)
    new_s = sorted(strb.keys() - stra.keys())
    gone_s = sorted(stra.keys() - strb.keys())
    log(f"strings A={len(stra)} B={len(strb)}; NEW={len(new_s)} GONE={len(gone_s)}")
    log("-- NEW in 24C69 (patched) --")
    for s in new_s:
        log(f"  + {s}")
    log("-- GONE from 24B156 --")
    for s in gone_s:
        log(f"  - {s}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
