"""Raw dump 0x1003249ec..0x100324a60 (verify call) + 0x100324af4 error path + verify_ucrt tail.
Also: function containing the verify call — find preceding pacibsp from 0x100324014.
"""
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

def raw(start, end, title):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    o = m.vm_to_off(start)
    regs = {}
    for ins in md.disasm(data[o:o + (end - start)], start):
        p = [x.strip() for x in ins.op_str.split(",")]
        ann = ""
        if ins.mnemonic == "adrp":
            try:
                regs[p[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                pass
        elif ins.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and ins.op_str.split(", ")[2].startswith("#"):
            b = regs.get(p[1])
            if isinstance(b, int):
                try:
                    v = b + int(ins.op_str.split(", ")[2][1:], 16)
                    regs[p[0]] = v
                except Exception:
                    pass
        elif ins.mnemonic in ("ldr", "ldur") and "[" in ins.op_str and regs:
            try:
                rest = ins.op_str[ins.op_str.index(",") + 1:].strip()
                inner = rest[1:-1]
                if ", #" in inner:
                    b, i2 = inner.split(", #")
                    imm = int(i2, 16) if i2.startswith("0x") else int(i2)
                else:
                    b, imm = inner, 0
                bv = regs.get(b.strip())
                if isinstance(bv, int):
                    tgt = bv + imm
                    if 0x1003D1000 <= tgt < 0x1003D3000:
                        try:
                            pv = struct.unpack_from("<Q", data, m.vm_to_off(tgt))[0]
                            if (pv >> 62) & 1 == 0:
                                pv = (pv & 0xFFFFFFFF) | 0x100000000
                                off = m.vm_to_off(pv)
                                s = data[off:data.index(b"\x00", off)][:60].decode("utf-8", "replace")
                                ann = f"  ; = {s!r}"
                        except Exception:
                            pass
            except Exception:
                pass
        elif ins.mnemonic == "bl" and ins.op_str.startswith("#"):
            nm = stub(int(ins.op_str.lstrip("#"), 16))
            if nm:
                ann = f"  ; {nm}"
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")

raw(0x1003249EC, 0x100324A60, "lockcrypto_verify call site")
raw(0x100324AE0, 0x100324B50, "error path 0x100324af4 + cset w26/x25")
raw(0x100324A08, 0x100324A20, "AccountToken nil check / error 0x13e")
