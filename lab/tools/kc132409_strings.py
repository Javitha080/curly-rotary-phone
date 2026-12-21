"""kc132409_strings: does OUR 24B156 (vulnerable) vs 24C69 (patched) carry the
duper-cves UAF-cluster fix strings? Targets from FINDINGS_02 section 3/5.2:

  132409/132439  vnode_link_lock_suspended            (vfs_vnode link-lock CAS)
  132537/145403  !upl->is_copyout_from                (vm_upl copyout invariant)
  132537/145403  vm_upl_sk_retype_back kalloc_type    (new fn panic)
  132460/132537  beyond snapshotted file size x2      (vmo snapshot fault)
  132460/132537  Invalid vmo_snapshot_policy value
  132460/132534  clamp partial-below RACK segment     (tcp_rack_output)
  132460         bytes_lost (%u) smaller than clamped length

Expectation: absent in 24B156, present in 24C69 -> fix landed, vuln live
on our device. Deviations printed loudly. mmap only (no full reads).

Evidence: lab/logs/kc132409_strings.txt
"""
import mmap
import pathlib

OLD = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled\kernelcache.24B156.bin")
NEW = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\ipsw\kernelcache.24C69.macho")

TARGETS = [
    ("132409/132439", b"vnode_link_lock_suspended"),
    ("132537/145403", b"!upl->is_copyout_from"),
    ("132537/145403", b"vm_upl_sk_retype_back: kalloc_type failed"),
    ("132460/132537", b"Attempted fault on a copy of a file beyond snapshotted file size"),
    ("132460/132537", b"Attempted fault on a copy of a file beyond snapshotted file size via vm_fault_page"),
    ("132460/132537", b"Invalid vmo_snapshot_policy value"),
    ("132460/132534", b"clamp partial-below RACK segment"),
    ("132460",        b"bytes_lost (%u) smaller than clamped length"),
    # controls: must be PRESENT in both (proves strings are readable)
    ("control",       b"vnode_link"),
    ("control",       b"tcp_rack_output"),
]


def open_mmap(p: pathlib.Path):
    f = open(p, "rb")
    mm = mmap.mmap(f.fileno(), 0, access=mmap.ACCESS_READ)
    print(f"{p.name}: {mm.size()} bytes, head={mm[:8].hex()}")
    head4 = mm[:4]
    if head4 not in (b"\xcf\xfa\xed\xfe", b"\xce\xfa\xed\xfe", b"\xca\xfe\xba\xbe"):
        idx = mm.find(b"bvx2")
        print(f"  WARNING not mach-o; bvx2 at {idx}")
        mm.close()
        f.close()
        if idx >= 0:
            import lzfse
            data = lzfse.decompress(pathlib.Path(p).read_bytes()[idx:])
            print(f"  lzfse -> {len(data)} bytes")
            return data, None, None
        raise SystemExit(f"{p}: unknown format")
    return mm, f, None


def main() -> None:
    old, oldf, _ = open_mmap(OLD)
    new, newf, _ = open_mmap(NEW)
    print()
    ok = True
    for cve, needle in TARGETS:
        o = old.find(needle)
        n = new.find(needle)
        o_s = f"PRESENT@0x{o:x}" if o >= 0 else "ABSENT  "
        n_s = f"PRESENT@0x{n:x}" if n >= 0 else "ABSENT  "
        flag = ""
        if cve == "control":
            if o < 0 or n < 0:
                flag = "  <-- CONTROL FAILED (strings not readable?)"
                ok = False
        else:
            if o >= 0 and n >= 0:
                flag = "  <-- in BOTH (fix not in 24C69 or string predates fix)"
            elif o < 0 and n < 0:
                flag = "  <-- in NEITHER (wrong build family / string differs)"
            elif o < 0 and n >= 0:
                flag = "  <-- FIXED-SIDE ONLY: vuln live on 24B156"
        print(f"[{cve:15s}] 24B156: {o_s} | 24C69: {n_s}{flag}")
    print("\ncontrols ok" if ok else "\nCONTROL FAILURE")
    for x in (old, new):
        if hasattr(x, "close"):
            x.close()
    for f in (oldf, newf):
        if f:
            f.close()


if __name__ == "__main__":
    main()
