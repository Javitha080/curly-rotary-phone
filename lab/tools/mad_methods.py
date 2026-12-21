"""mad_methods.py: list all -[MobileActivationDaemon *] methods (and protocol
declarations) containing 'ctivat', 'unbrick', 'session', 'handle', 'activate'.
Also dump the XPC protocol (__objc_protolist) method names via methname scan.
"""
import pathlib
import struct

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
data = pathlib.Path(BIN).read_bytes()

ncmds = struct.unpack_from("<I", data, 16)[0]
off = 32
symtab = None
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from("<II", data, off)
    if cmd == 0x2:
        symtab = struct.unpack_from("<IIII", data, off + 8)
    off += cmdsz

symoff, nsyms, stroff, _ = symtab
syms = []
for i in range(nsyms):
    so, sc, ti, si, d = struct.unpack_from("<IBBHQ", data, symoff + i * 16)
    if d:
        name = data[stroff + so:stroff + so + 200].split(b"\0")[0].decode("latin1")
        syms.append((d, name))
syms.sort()

KEYS = ("ctivat", "unbrick", "handle", "session", "hello", "record")
seen = set()
for d, n in syms:
    if "MobileActivationDaemon" in n and not n.startswith("_") or \
       (n.startswith("-[MobileActivation") or n.startswith("+[MobileActivation")):
        low = n.lower()
        if any(k in low for k in KEYS) and n not in seen:
            seen.add(n)
            print(f"  {hex(d)}  {n}")

print("\n== all MobileActivationDaemon methods (count) ==")
allm = [n for d, n in syms if "MobileActivationDaemon" in n]
print(len(set(allm)))
