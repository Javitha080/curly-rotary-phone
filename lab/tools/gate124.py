"""gate124 -- close every remaining +0x58 writer shape, whole binary.

Missing coverage identified from gate120/122/123:
  - literal str/stp [xN,#0x58] never scanned in 0x100000000..0x1001f0000
    or 0x1002b0000..0x100320000 (holds _load_identity etc.)
  - setter helper 0x10034f180 (called with w2=0x38 for serverKP) not decoded
  - 0x100321bf8 (target of mov w1,#0x58 from _load_identity /
    _libaks_ref_key_create_with_blob) not decoded
  - keygen _TcswZQtsc8hw 0x100340ea8 head not decoded
  - register-offset stores (str xN,[xM,xK] with xK=0x58) not scanned

Sections:
  [A] whole-binary literal #0x58 access map (heap reads+writes; stack counted)
  [B] decode 0x10034f180 + all bl callers + their w2 immediate
  [C] decode 0x100321bf8 head; windows of the two mov-w1-#0x58 call sites
  [D] keygen 0x100340ea8 head window (what material it creates)
  [E] index-form scan: mov wN,#0x58 then store [xM,xN] within 6 insns
      + chain-form add #0x50 -> add #8 then store

Evidence: lab/logs/gate124-out.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import capstone  # noqa: E402
import fixups  # noqa: E402
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True
L: list[str] = []
fixups_got = dict(fixups.got_binds())

syms = []
p = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm"
    r"\syms-mad-24B156.txt")
for line in p.read_text(encoding="utf-8", errors="replace").splitlines():
    if "  " in line:
        a, n = line.split("  ", 1)
        try:
            syms.append((int(a, 16), n))
        except ValueError:
            pass
syms.sort()


def name_at(va: int) -> str:
    best = ("", 0)
    for d, n in syms:
        if d <= va and n:
            best = (n, d)
        elif d > va:
            break
    if best[0]:
        return "%s+%s" % (best[0], hex(va - best[1])) if va != best[1] else best[0]
    return "?"


def stub_got(tva: int) -> str | None:
    try:
        regs: dict[str, int] = {}
        for k in range(4):
            o = m.vm_to_off(tva + 4 * k)
            if o is None:
                return None
            ins = next(iter(md.disasm(data[o:o + 4], tva + 4 * k)), None)
            if ins is None:
                return None
            ops = [x.strip() for x in ins.op_str.split(",")]
            if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
                regs[ops[0]] = int(ops[1][1:], 16)
            elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                    and ops[0] in regs and ops[1] in regs:
                regs[ops[0]] = regs[ops[1]] + int(ops[2][1:], 16)
            elif ins.mnemonic == "ldr" and "[" in ins.op_str:
                base = ins.op_str.split("[")[1].split(",")[0].strip().rstrip("]")
                if base in regs:
                    g = regs[base]
                    if "#0x" in ins.op_str:
                        g += int(ins.op_str.split("#")[1].split("]")[0], 16)
                    nm = fixups_got.get(g)
                    if nm:
                        return nm
        return None
    except Exception:  # noqa: BLE001
        return None


def ann(t: int) -> str:
    nm = stub_got(t)
    return nm if nm else name_at(t)


def base_reg(op_str: str) -> str | None:
    if "[" not in op_str:
        return None
    inner = op_str.split("[")[1].split("]")[0]
    return inner.split(",")[0].strip()


STORE = {"str", "stp", "stur", "strb", "strh"}
LOAD = {"ldr", "ldp", "ldur", "ldrb", "ldrh"}


def window(va: int, end: int, label: str) -> list[str]:
    out = ["[%s] %s..%s:" % (label, hex(va), hex(end))]
    cur = va
    adrp: dict[str, int] = {}
    while cur < end:
        o = m.vm_to_off(cur)
        if o is None:
            out.append("    %s: <gap>" % hex(cur))
            cur += 4
            continue
        ins = next(iter(md.disasm(data[o:o + 4], cur)), None)
        if ins is None:
            out.append("    %s: .long" % hex(cur))
            cur += 4
            continue
        ops = [x.strip() for x in ins.op_str.split(",")]
        note = ""
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp and ops[1] in adrp:
            adrp[ops[0]] = adrp[ops[1]] + int(ops[2][1:], 16)
        elif ins.mnemonic == "ldr" and "[" in ins.op_str:
            inner = ins.op_str.split("[")[1].split("]")[0]
            parts = [q2.strip() for q2 in inner.split(",")]
            if parts[0] in adrp:
                base = adrp[parts[0]]
                if len(parts) == 2 and parts[1].startswith("#0x"):
                    base += int(parts[1].lstrip("#"), 16)
                o2 = m.vm_to_off(base)
                if o2 is not None:
                    v = struct.unpack_from("<Q", data, o2)[0]
                    note = "  ; [%s] = %s" % (hex(base), hex(v))
                adrp.pop(ops[0], None)
            else:
                adrp.pop(ops[0], None)
        elif ins.mnemonic == "bl":
            try:
                t = int(ins.op_str.lstrip("#"), 16)
                note = "  ; -> %s %s" % (hex(t), ann(t))
            except ValueError:
                pass
        elif ins.mnemonic in STORE:
            note += "  ; **STORE**"
        elif ins.mnemonic in LOAD:
            note += "  ; (load)"
        if "#0x58" in ins.op_str:
            note += "  <== +0x58"
        out.append("    %s: %s %s%s" % (hex(cur), ins.mnemonic, ins.op_str, note))
        cur += 4
    out.append("")
    return out


def find_bls(target: int) -> list[int]:
    out = []
    for seg in m.segments:
        nm = seg.get("name") or ""
        if nm not in ("__TEXT_EXEC", "__TEXT"):
            continue
        va0 = seg["vmaddr"]
        sz = seg.get("vmsize") or 0
        cur = va0
        while cur < va0 + sz:
            o = m.vm_to_off(cur)
            if o is None:
                cur += 4
                continue
            chunk = data[o:o + min(0x8000, va0 + sz - cur)]
            for ins in md.disasm(chunk, cur):
                if ins.mnemonic == "bl":
                    try:
                        t = int(ins.op_str.lstrip("#"), 16)
                    except ValueError:
                        continue
                    if t == target:
                        out.append(ins.address)
            cur += 0x8000
    return out


def code_insns():
    for seg in m.segments:
        nm = seg.get("name") or ""
        if nm not in ("__TEXT_EXEC", "__TEXT"):
            continue
        va0 = seg["vmaddr"]
        sz = seg.get("vmsize") or 0
        cur = va0
        while cur < va0 + sz:
            o = m.vm_to_off(cur)
            if o is None:
                cur += 4
                continue
            chunk = data[o:o + min(0x8000, va0 + sz - cur)]
            for ins in md.disasm(chunk, cur):
                yield ins
            cur += 0x8000


# --- [A] whole-binary literal #0x58 map ------------------------------------
heap_w: list[str] = []
heap_r: list[str] = []
stack_n = 0
n_ins = 0
for ins in code_insns():
    n_ins += 1
    if "#0x58" not in ins.op_str and "#88" not in ins.op_str:
        continue
    if ins.mnemonic not in (STORE | LOAD):
        continue
    b = base_reg(ins.op_str)
    if b == "sp" or b == "x29":
        stack_n += 1
        continue
    line = "%s  %s %s  | %s" % (
        hex(ins.address), ins.mnemonic, ins.op_str, name_at(ins.address))
    if ins.mnemonic in STORE:
        heap_w.append(line)
    else:
        heap_r.append(line)

L.append("[A] whole-binary literal #0x58 map (%d insns total):" % n_ins)
L.append("  stack-slot accesses: %d" % stack_n)
L.append("  HEAP WRITES: %d" % len(heap_w))
for h in heap_w:
    L.append("    " + h)
L.append("  HEAP READS: %d" % len(heap_r))
for h in heap_r:
    L.append("    " + h)

# --- [B] setter helper 0x10034f180 -----------------------------------------
L.append("")
L.append("[B] setter helper 0x10034f180:")
L.append("  sym=%s stub=%s" % (name_at(0x10034F180), stub_got(0x10034F180)))
all_lines: list[str] = []
all_lines += window(0x10034F180, 0x10034F180 + 0x40, "setter head")
cs = find_bls(0x10034F180)
L.append("  bl callers: %d" % len(cs))
for c in cs:
    # look back 6 insns for mov w2/w1 immediate
    imm = ""
    for k in range(1, 7):
        o = m.vm_to_off(c - 4 * k)
        if o is None:
            continue
        s = next(iter(md.disasm(data[o:o + 4], c - 4 * k)), None)
        if s and s.mnemonic == "mov":
            toks = [t.strip() for t in s.op_str.split(",")]
            if len(toks) == 2 and toks[1].startswith("#"):
                imm = "%s=%s" % (toks[0], toks[1])
                break
    L.append("    %s  w2imm=%s  %s" % (hex(c), imm, name_at(c)))

# --- [C] 0x100321bf8 + call sites ------------------------------------------
L.append("")
L.append("[C] 0x100321bf8 (target of mov w1,#0x58):")
L.append("  sym=%s stub=%s" % (name_at(0x100321BF8), stub_got(0x100321BF8)))
all_lines += window(0x100321BF8, 0x100321BF8 + 0x60, "0x100321bf8 head")
all_lines += window(0x1003129E0, 0x100312A90, "_load_identity call site")
all_lines += window(0x100338F10, 0x100338FA0, "aks_ref_key_create call site")

# --- [D] keygen head --------------------------------------------------------
L.append("")
L.append("[D] keygen 0x100340ea8 (_TcswZQtsc8hw):")
all_lines += window(0x100340EA8, 0x100340EA8 + 0x130, "keygen head")

# --- [E] index-form + chain-form -------------------------------------------
idx_hits: list[str] = []
chain_hits: list[str] = []
ins_list = list(code_insns())
for i, ins in enumerate(ins_list):
    ops = [t.strip() for t in ins.op_str.split(",")]
    if ins.mnemonic == "mov" and len(ops) == 2 and ops[1] in ("#0x58", "#88"):
        dest = ops[0]
        for j in range(i + 1, min(i + 7, len(ins_list))):
            s = ins_list[j]
            if s.mnemonic in STORE and "[" in s.op_str:
                inner = s.op_str.split("[")[1].split("]")[0]
                if ", " + dest in inner or inner.endswith(dest):
                    idx_hits.append(
                        "%s mov %s -> %s %s | %s" % (
                            hex(ins.address), ins.op_str, s.mnemonic, s.op_str,
                            name_at(s.address)))
                    break
            if s.mnemonic == "bl":
                break
    if ins.mnemonic == "add" and len(ops) == 3 and ops[2] == "#0x50":
        dest = ops[0]
        for j in range(i + 1, min(i + 4, len(ins_list))):
            s = ins_list[j]
            sops = [t.strip() for t in s.op_str.split(",")]
            if s.mnemonic == "add" and len(sops) == 3 and sops[0] == dest \
                    and sops[1] == dest and sops[2] in ("#8", "#0x8"):
                # now look for store through dest
                for k in range(j + 1, min(j + 6, len(ins_list))):
                    t2 = ins_list[k]
                    if t2.mnemonic in STORE and "[" in t2.op_str:
                        b2 = base_reg(t2.op_str)
                        if b2 == dest:
                            chain_hits.append(
                                "%s %s -> %s %s | %s" % (
                                    hex(ins.address), ins.op_str, t2.mnemonic,
                                    t2.op_str, name_at(t2.address)))
                            break
                    if t2.mnemonic == "bl":
                        break
                break

L.append("")
L.append("[E] index-form (mov #0x58 then store [xM,xN]): %d" % len(idx_hits))
for h in idx_hits[:40]:
    L.append("    " + h)
L.append("  chain-form (add #0x50 + add #8 then store): %d" % len(chain_hits))
for h in chain_hits[:40]:
    L.append("    " + h)

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate124-out.txt")
outp.write_text("\n".join(L + all_lines), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L) + len(all_lines), outp))
