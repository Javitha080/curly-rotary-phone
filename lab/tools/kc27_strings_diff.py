"""kc27_strings_diff: full cstring diff 24B156 (vulnerable) vs 24C69 (fixed).

KC container layout: section headers are STRIPPED (nsects=0), so extract
null-terminated printable runs directly from segment file ranges, EXCLUDING
code segments (__TEXT_EXEC, __TEXT_BOOT_EXEC) and metadata (__PRELINK_INFO,
__LINKEDIT) where instruction/plist bytes would pollute the census.

Every string Apple ADDED in 24C69 is a new assert/log/check = a fix site.
Sanity checks printed: known fix strings must land in added, known shared
strings in common.

Evidence: lab/logs/kc27_strings_diff.txt
"""
import mmap
import pathlib
import re
import struct

OLD = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled\kernelcache.24B156.bin")
NEW = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\ipsw\kernelcache.24C69.macho")

EXCLUDE_SEGMENTS = {"__TEXT_EXEC", "__TEXT_BOOT_EXEC", "__PRELINK_INFO", "__LINKEDIT"}
RUN_RE = re.compile(rb"(?:(?<=\x00)|\A)([\x20-\x7e]{4,})(?=\x00|\Z)")


def open_mmap(p: pathlib.Path):
    f = open(p, "rb")
    mm = mmap.mmap(f.fileno(), 0, access=mmap.ACCESS_READ)
    return mm, f


def segments(mm) -> list[tuple[str, int, int]]:
    ncmds = struct.unpack_from("<I", mm, 16)[0]
    off = 32
    out = []
    for _ in range(ncmds):
        cmd, cmdsz = struct.unpack_from("<II", mm, off)
        if cmd == 0x19:
            name = mm[off + 8:off + 24].split(b"\0")[0].decode()
            fileoff, filesize = struct.unpack_from("<QQ", mm, off + 40)
            out.append((name, fileoff, filesize))
        off += cmdsz
    return out


def collect(mm) -> set[bytes]:
    strs: set[bytes] = set()
    for name, fileoff, filesize in segments(mm):
        if name in EXCLUDE_SEGMENTS:
            continue
        blob = bytes(mm[fileoff:fileoff + filesize])
        found = RUN_RE.findall(blob)
        strs.update(found)
    return strs


def tag(s: bytes) -> str:
    t = s.decode()
    if "@%s:%d" in t or "@%s:%u" in t:
        return "ASSERT"
    if any(w in t.lower() for w in ("panic", "failed", "invalid", "corrupt",
                                    "underflow", "overflow", "double", "uaf",
                                    "use-after", "beyond", "mismatch", "not allowed",
                                    "suspended", "dead", "bad ", "illegal")):
        return "CHECK"
    if " " not in t and len(t) < 60:
        return "IDENT"
    return "log"


def main() -> None:
    old_mm, old_f = open_mmap(OLD)
    new_mm, new_f = open_mmap(NEW)

    print("24B156 segments:")
    for n, o, s in segments(old_mm):
        mark = " EXCLUDED" if n in EXCLUDE_SEGMENTS else ""
        print(f"   {n:20s} file=0x{o:x}+0x{s:x}{mark}")

    old = collect(old_mm)
    new = collect(new_mm)
    added = sorted(new - old)
    removed = sorted(old - new)
    print(f"\ncommon={len(old & new)}  added_in_24C69={len(added)}  "
          f"removed_in_24C69={len(removed)}  (old={len(old)} new={len(new)})")

    # sanity: known receipts from kc132409_strings must classify correctly
    print("\n== sanity ==")
    for probe, want in ((b"vnode_link_lock_suspended", "added"),
                        (b"vnode_link_lock", "common"),
                        (b"tcp_rack_output", "common"),
                        (b"!upl->is_copyout_from", "added")):
        where = ("added" if probe in new - old else
                 "removed" if probe in old - new else
                 "common" if probe in old & new else "MISSING")
        ok = "OK" if where == want or (want == "common" and where == "common") else "FAIL"
        print(f"   [{ok}] {probe.decode()!r} -> {want} (got {where})")

    print("\n== ADDED in 24C69 (fix sites) ==")
    for s in added:
        print(f"  [{tag(s):5s}] {s.decode()}")

    print("\n== REMOVED in 24C69 ==")
    for s in removed:
        print(f"  {s.decode()}")

    for mm, f in ((old_mm, old_f), (new_mm, new_f)):
        mm.close()
        f.close()


if __name__ == "__main__":
    main()
