#!/usr/bin/env python3
"""Scan a Mach-O kernelcache for symbol names matching PPL/OOP-JIT terms."""
import struct
import sys


def main(path):
    d = open(path, "rb").read()
    magic, cpu, sub, ftype, ncmds, sizeofcmds, flags, res = struct.unpack_from("<IiiIIIII", d, 0)
    print("magic=%#x cpu=%#x ftype=%d ncmds=%d sizeofcmds=%d" % (magic, cpu, ftype, ncmds, sizeofcmds))
    off = 32
    segs = []
    symtab = None
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<II", d, off)
        if cmd == 0x19:
            name = d[off + 8:off + 24].split(b"\0")[0].decode("latin1")
            vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", d, off + 24)
            nsects = struct.unpack_from("<I", d, off + 64)[0]
            segs.append((name, vmaddr, vmsize, fileoff, filesize, nsects))
        elif cmd == 0x2:
            symtab = struct.unpack_from("<IIII", d, off + 8)
        off += cmdsize
    for s in segs:
        print("SEG %-16s vm=%#x vmsize=%#x foff=%#x fsize=%#x sects=%d" % (s[0], s[1], s[2], s[3], s[4], s[5]))
    if not symtab:
        print("no LC_SYMTAB")
        return
    symoff, nsyms, stroff, strsize = symtab
    print("symoff=%#x nsyms=%d stroff=%#x strsize=%#x" % (symoff, nsyms, stroff, strsize))
    pats = ["pmap_cs", "allow_invalid", "pmap_allow_invalid", "oop_jit", "oopjit", "OOPJit", "OOP-JIT"]
    hits = 0
    all_pmap = 0
    for i in range(nsyms):
        n_strx, n_type, n_sect, n_desc, n_value = struct.unpack_from("<IBBHQ", d, symoff + i * 16)
        if n_strx >= strsize:
            continue
        end = d.find(b"\0", stroff + n_strx)
        nm = d[stroff + n_strx:end].decode("latin1")
        ln = nm.lower()
        if "pmap" in ln:
            all_pmap += 1
        if any(p.lower() in ln for p in pats):
            print("SYM %#x type=%#x sect=%d %s" % (n_value, n_type, n_sect, nm))
            hits += 1
    print("pmap symbols=%d matched=%d" % (all_pmap, hits))


if __name__ == "__main__":
    main(sys.argv[1])
