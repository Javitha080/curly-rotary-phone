"""Follow-up:
A. annotate performMigrationWithCompletion 0x10032a680..0x10032a760
   -> entitlement name passed to isEntitled: + error path
B. block-literal refs to 0x10033c7f8 (masked low32) + who registers it
C. main w26 condition dump 0x10033c300..0x10033c410
D. isEntitled: cstring arg search: annotate requestDeviceReactivation? (no isEntitled there)
   also scan ALL MobileActivationDaemon methods for isEntitled: call sites
   -> annotate first 0x40 around each to get the entitlement string
"""
from __future__ import annotations
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def qword(va):
    return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]

def dec(v):
    return (v & 0xFFFFFFFF) | TEXT

def read_cstr(va, limit=300):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

bind_by_addr = m.bind_slots if isinstance(m.bind_slots, dict) else {}

def annotate(start, end, title, mark_addrs=()):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    o = m.vm_to_off(start)
    regs = {}
    for ins in md.disasm(data[o:o + (end - start)], start):
        ann = ""
        p = [x.strip() for x in ins.op_str.split(",")]
        if ins.mnemonic == "adrp":
            try:
                regs[p[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                regs[p[0]] = None
        elif ins.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and ins.op_str.split(", ")[2].startswith("#"):
            b_ = regs.get(p[1])
            if isinstance(b_, int):
                try:
                    imm_s = ins.op_str.split(", ")[2][1:]
                    v = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs[p[0]] = v
                    s = read_cstr(v, 110)
                    if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                        ann = f"  ; str {s!r}"
                    else:
                        try:
                            pv = dec(qword(v))
                            s2 = read_cstr(pv, 110)
                            if s2 and len(s2) > 2 and all(32 <= ord(c) < 127 for c in s2):
                                ann = f"  ; cfstr {s2!r}"
                            else:
                                bn = bind_by_addr.get(v)
                                if bn:
                                    ann = f"  ; bind {bn}"
                        except Exception:
                            pass
                except Exception:
                    regs[p[0]] = None
            else:
                regs[p[0]] = None
        elif ins.mnemonic in ("ldr", "ldur"):
            try:
                rest = ins.op_str[ins.op_str.index(",") + 1:].strip()
                if rest.startswith("[") and rest.endswith("]"):
                    inner = rest[1:-1]
                    if ", #" in inner:
                        b, is_ = inner.split(", #")
                        immv = int(is_, 16) if is_.startswith("0x") else int(is_)
                    else:
                        b, immv = inner.strip(), 0
                    bv = regs.get(b)
                    if isinstance(bv, int):
                        tgt = bv + immv
                        try:
                            pv = dec(qword(tgt))
                            s = read_cstr(pv, 110)
                            if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                                ann = f"  ; = {s!r}"
                                regs[p[0]] = ("s", s)
                            else:
                                bn = bind_by_addr.get(tgt)
                                if bn:
                                    ann = f"  ; bind {bn}"
                                regs[p[0]] = None
                        except Exception:
                            regs[p[0]] = None
                    else:
                        regs[p[0]] = None
            except Exception:
                regs[p[0]] = None
        elif ins.mnemonic == "mov" and len(p) == 2:
            if p[1].startswith("#"):
                try:
                    regs[p[0]] = int(p[1][1:], 0)
                except Exception:
                    regs[p[0]] = None
            else:
                regs[p[0]] = regs.get(p[1])
        elif ins.mnemonic == "bl" and ins.op_str.startswith("#"):
            nm = stub(int(ins.op_str.lstrip("#"), 16))
            if nm:
                ann = f"  ; {nm}"
        mark = " <<<" if ins.address in mark_addrs else ""
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}{mark}")

# A. isEntitled arg in performMigrationWithCompletion
annotate(0x10032A670, 0x10032A770, "performMigrationWithCompletion: isEntitled gate")

# B. block refs (masked)
print("\n== block literal refs to 0x10033c7f8 ==")
low = 0x10033C7F8 & 0xFFFFFFFF
want = struct.pack("<I", low)
for seg in m.segments:
    fo, fs, va = seg["fileoff"], seg["filesize"], seg["vmaddr"]
    chunk = data[fo:fo + fs]
    pp = 0
    while True:
        jj = chunk.find(want, pp)
        if jj == -1:
            break
        if jj % 8 == 0 and (struct.unpack_from("<Q", chunk, jj)[0] & 0xFFFFFFFF) == low:
            print(f"  slot {va+jj:#x} (literal start ~{va+jj-8:#x})")
        pp = jj + 1

# C. w26 condition in main
annotate(0x10033C2C0, 0x10033C410, "main: condition before startup performMigration")

# D. all isEntitled: call sites in binary + entitlement string
print("\n== all isEntitled: call sites ==")
o0 = m.vm_to_off(TEXT)
# find the isEntitled stub address via bind_slots
ent_stub = None
for addr, nm in (bind_by_addr.items() if isinstance(bind_by_addr, dict) else []):
    if nm == "_objc_msgSend$isEntitled:":
        ent_stub = addr
        break
print(f"isEntitled stub: {ent_stub and hex(ent_stub)}")
if ent_stub:
    for off4 in range(0, 0x3D0000 - 4, 4):
        w = struct.unpack_from("<I", data, o0 + off4)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm26 = w & 0x3FFFFFF
            if imm26 & (1 << 25):
                imm26 -= (1 << 26)
            if TEXT + off4 + imm26 * 4 == ent_stub:
                va = TEXT + off4
                annotate(va - 0x40, va + 0x10, f"isEntitled call {va:#x}", mark_addrs=(va,))
