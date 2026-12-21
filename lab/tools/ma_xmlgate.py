"""A. dump embedded XML blobs near 0x1003cb683, 0x1004675cc, 0x100470767,
   0x100471198, 0x1004715a2 (walk back to '<?' / '<plist' / '<key>')
B. xrefs to isEntitled:/valueForEntitlement:/isHostConnection within
   performMigrationWithCompletion (0x10032a4fc-0x10032a840),
   unbrickDevice (0x10032e5fc-0x10032e940), getActivationState (0x10032a34c-0x10032a4fc)
C. who registers block 0x10033c7f8 (adrp/add refs to its address)
D. decode w26 assignment before 0x10033c404 in main (dump 0x10033c300-0x10033c410)
"""
from __future__ import annotations
import pathlib, struct, sys, re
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

# ---- A. XML blobs ----
for anchor in (0x1003CB683, 0x1004675CC, 0x100470767, 0x100471198, 0x1004715A2):
    off = m.vm_to_off(anchor)
    # walk back to a plausible start
    s = off
    while s > 0 and data[s-1] not in (0,) and off - s < 4000:
        s -= 1
        if data[s:s+6] in (b"<?xml ", b"<plist", b"<?xml"):
            break
        if data[s:s+5] == b"<dict" or data[s:s+5] == b"<key>":
            break
    e = off
    while e < len(data) and data[e] != 0 and e - s < 6000:
        e += 1
    blob = data[s:e].decode("utf-8", "replace")
    # trim to printable
    print(f"\n== blob near {anchor:#x} (start {TEXT+s:#x}, len {e-s}) ==")
    print(blob[:3000])

# ---- B. entitlement checks inside key methods ----
def scan_calls(lo, hi, title):
    print(f"\n== {title} {lo:#x}-{hi:#x} ==")
    o0 = m.vm_to_off(TEXT)
    for va in range(lo, hi, 4):
        w = struct.unpack_from("<I", data, m.vm_to_off(va))[0]
        if (w & 0xFC000000) == 0x94000000:
            imm26 = w & 0x3FFFFFF
            if imm26 & (1 << 25):
                imm26 -= (1 << 26)
            tgt = va + imm26 * 4
            nm = stub(tgt)
            if nm and any(k in nm for k in ("isEntitled", "valueForEntitlement", "isHostConnection",
                                            "callingProcessName", "performMigration", "_handle_",
                                            "_use_hactivation", "_dataMigration", "maLog",
                                            "createAndLogError", "dark")):
                print(f"  {va:#x} -> {tgt:#x} {nm}")

scan_calls(0x10032A4FC, 0x10032A840, "performMigrationWithCompletion")
scan_calls(0x10032E5FC, 0x10032E940, "unbrickDeviceWithCompletionBlock")
scan_calls(0x10032A34C, 0x10032A4FC, "getActivationStateWithCompletionBlock")
scan_calls(0x10032DF40, 0x10032E11C, "isDeviceBrickedWithCompletionBlock")

# ---- C. refs to block 0x10033c7f8 ----
print("\n== refs to block func 0x10033c7f8 (as block invoke ptr) ==")
want = struct.pack("<I", 0x10033C7F8)
for seg in m.segments:
    fo, fs, va = seg["fileoff"], seg["filesize"], seg["vmaddr"]
    chunk = data[fo:fo + fs]
    pp = 0
    while True:
        jj = chunk.find(want, pp)
        if jj == -1:
            break
        if jj % 8 == 0 and (struct.unpack_from("<Q", chunk, jj)[0] & 0xFFFFFFFF) == 0x10033C7F8:
            bva = va + jj - 8
            print(f"  block literal near {bva:#x} (invoke slot {va+jj:#x})")
        pp = jj + 1

# ---- D. w26 before 0x10033c404 ----
annotate(0x10033C300, 0x10033C410, "main: w26 condition before startup performMigration")
