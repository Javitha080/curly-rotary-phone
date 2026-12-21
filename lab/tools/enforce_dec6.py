"""enforce_dec6: find symbols matching *ucrt_enforced*, dump the stub, follow
its selector reference, then find the real imp via the class method list
(DeviceType). Also dump symbols matching *DeviceType* to locate class/method
list structures.
"""
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
TEXT_VA = 0x100000000
data = pathlib.Path(BIN).read_bytes()

ncmds = struct.unpack_from("<I", data, 16)[0]
off = 32
segments = []
symtab = None
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from("<II", data, off)
    if cmd == 0x19:
        vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", data, off + 24)
        segments.append((vmaddr, vmsize, fileoff, filesize))
    elif cmd == 0x2:
        symtab = struct.unpack_from("<IIII", data, off + 8)
    off += cmdsz


def va2off(va):
    for vmaddr, vmsize, fileoff, filesize in segments:
        if vmaddr <= va < vmaddr + filesize:
            return fileoff + (va - vmaddr)
    return None


symoff, nsyms, stroff, _ = symtab
syms = []
for i in range(nsyms):
    so, sc, ti, si, d = struct.unpack_from("<IBBHQ", data, symoff + i * 16)
    if d:
        name = data[stroff + so:stroff + so + 200].split(b"\0")[0].decode("latin1")
        syms.append((d, name))
syms.sort()

print("[syms matching ucrt_enforced / DeviceType:]")
targets = []
for d, n in syms:
    if "ucrt_enforced" in n.lower() or "devicetype" in n.lower():
        targets.append((d, n))
        print(f"  {hex(d)}  {n}")

md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.detail = True


def dump(start, size, title):
    print(f"\n== {title} 0x{start:x} ==")
    o = va2off(start)
    if o is None:
        print("  <no mapping>")
        return
    for insn in md.disasm(data[o:o + size], start):
        extra = ""
        if insn.mnemonic == "bl":
            for op in insn.operands:
                if op.type == CS_OP_IMM:
                    best = None
                    for d2, n2 in syms:
                        if d2 <= op.imm:
                            best = (d2, n2)
                        else:
                            break
                    if best:
                        extra = f"  ; {best[1]}" if best[0] == op.imm else f"  ; {best[1]}+{op.imm-best[0]:x}"
        safe = extra.encode("cp1252", "replace").decode("cp1252")
        print(f"  0x{insn.address:x}: {insn.mnemonic:8s} {insn.op_str}{safe}")


for d, n in targets:
    if "msgSend$ucrt" in n or n.endswith("ucrt_enforced"):
        dump(d, 0x60, n)
