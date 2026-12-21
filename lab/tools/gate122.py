"""gate122 -- identify THE +0x58 {ptr,len} pair writer(s).

gate120/121 findings driving this:
  - _validateSignatureEC reads key = {ptr,len} = ldp [arg0+0x58].
  - session-region pair-WRITE candidates at +0x58:
      0x100330f24  stp x8, x9, [x10, #0x58]   <- top candidate
      0x100344d18  stp x8, x9, [x10, #0x58]
      0x100334008  stp xzr, xzr, [x10, #0x58] (clear)
  - CMSDecoder global ctor at 0x10031ff30 exonerated (static init).

Dumps:
  [A] symtab name + enclosing walk-back for 0x100330f24 / 0x100344d18 / 0x100334008
  [B] window 0x100330e80..0x100330f80 (x8/x9 origin for top candidate)
  [C] window 0x100344c60..0x100344d60 (second candidate context)
  [D] bl callers of enclosing fn(s) from [A]
  [E] cstring at 0x10035358c (null-key error in _validateSignatureEC)
  [F] cfstring/cstring scan for setter selector names: "setPublicKey",
      "setServerKey", "setSessionKey", "setKeyData", "publicKey", "serverKey"

Evidence: lab/logs/gate122-out.txt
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
        return f"{best[0]}+{hex(va - best[1])}" if va != best[1] else best[0]
    return "?"


def qword(va: int) -> int | None:
    o = m.vm_to_off(va)
    if o is None:
        return None
    return struct.unpack_from("<Q", data, o)[0]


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


def ann_bl(t: int) -> str:
    nm = stub_got(t)
    if nm:
        return nm
    return name_at(t)


def window(va: int, end: int, label: str) -> list[str]:
    out = [f"[{label}] {hex(va)}..{hex(end)}:"]
    cur = va
    adrp: dict[str, int] = {}
    while cur < end:
        o = m.vm_to_off(cur)
        if o is None:
            out.append(f"    {hex(cur)}: <gap>")
            cur += 4
            continue
        ins = next(iter(md.disasm(data[o:o + 4], cur)), None)
        if ins is None:
            out.append(f"    {hex(cur)}: .long")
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
                v = qword(base)
                if v is not None:
                    note = f"  ; [{hex(base)}] = {v:#x}"
                adrp.pop(ops[0], None)
            else:
                adrp.pop(ops[0], None)
        elif ins.mnemonic == "bl":
            try:
                t = int(ins.op_str.lstrip("#"), 16)
                note = f"  ; -> {hex(t)} {ann_bl(t)}"
            except ValueError:
                pass
        elif ins.mnemonic in ("str", "stp", "stur", "strb", "strh", "ldp", "ldur"):
            note += "  ; **STORE**" if ins.mnemonic[0] == "s" else "  ; (load)"
        if "#0x58" in ins.op_str:
            note += "  <== +0x58"
        out.append(f"    {hex(cur)}: {ins.mnemonic} {ins.op_str}{note}")
        cur += 4
    out.append("")
    return out


def enc_back(va: int, lo: int = 0x100000000) -> int:
    c = va
    while c > lo:
        o = m.vm_to_off(c)
        if o is None:
            c -= 4
            continue
        ins = next(iter(md.disasm(data[o:o + 4], c)), None)
        if ins and ins.mnemonic in ("pacibsp", "paciasp"):
            return c
        c -= 4
    return 0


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


def cstr_at(va: int, n: int = 160) -> str | None:
    o = m.vm_to_off(va)
    if o is None:
        return None
    b = data[o:o + n]
    z = b.find(b"\x00")
    if z == 0:
        return ""
    if z > 0:
        b = b[:z]
    try:
        return b.decode("utf-8")
    except UnicodeDecodeError:
        return None


# --- [A] enclosing fns ------------------------------------------------------
targets = [0x100330F24, 0x100344D18, 0x100334008, 0x10032633C]
encs: dict[int, int] = {}
L.append("[A] enclosing fns:")
for t in targets:
    e = enc_back(t)
    encs[t] = e
    L.append(f"  {hex(t)} -> enc {hex(e)}  {name_at(e)}")

# --- [B] window top candidate ----------------------------------------------
all_lines: list[str] = []
top = 0x100330F24
if encs[top]:
    b0 = max(encs[top], top - 0x140)
else:
    b0 = top - 0x140
all_lines += window(b0, top + 0x60, "B top-candidate context")

# --- [C] window second candidate -------------------------------------------
sec = 0x100344D18
all_lines += window(sec - 0x120, sec + 0x60, "C second-candidate context")

# --- [D] bl callers of enclosing fns ---------------------------------------
L.append("")
L.append("[D] bl callers of enclosing fns:")
seen_e: set[int] = set()
for t in targets:
    e = encs[t]
    if not e or e in seen_e:
        continue
    seen_e.add(e)
    cs = find_bls(e)
    L.append(f"  enc {hex(e)} {name_at(e)}: {len(cs)} callers")
    for c2 in cs[:12]:
        L.append(f"    {hex(c2)}  {name_at(c2)}")
    if not cs:
        L.append("    (none)")

# --- [E] null-key error string ---------------------------------------------
L.append("")
L.append("[E] string at 0x10035358c (null-key path in _validateSignatureEC):")
s = cstr_at(0x10035358C)
L.append(f"  {s!r}")
# also nearby strings
for off in range(0x560, 0x5E0, 4):
    va = 0x100353000 + off
    s2 = cstr_at(va, 120)
    if s2 and len(s2) > 4 and all(32 <= ord(c) < 127 for c in s2[:20]):
        L.append(f"  {hex(va)}: {s2[:100]!r}")

# --- [F] setter-selector strings -------------------------------------------
L.append("")
L.append("[F] selector-ish strings:")
needles = [b"setPublicKey", b"setServerKey", b"setSessionKey", b"setKeyData",
           b"serverPublicKey", b"sessionKey", b"publicKey", b"setKey:",
           b"keyData", b"setObject:forKeyedSubscript", b"setActivationKey"]
# scan __objc_methname + __cstring via segments
for seg in m.segments:
    nm = seg.get("name") or ""
    if nm not in ("__TEXT", "__DATA_CONST", "__DATA"):
        continue
    va0 = seg["vmaddr"]
    fsz = seg.get("filesize") or 0
    o0 = seg.get("fileoff") or 0
    blob = data[o0:o0 + fsz]
    for nd in needles:
        start = 0
        while True:
            i = blob.find(nd, start)
            if i < 0:
                break
            # read the full cstring
            endz = blob.find(b"\x00", i)
            s3 = blob[i:endz if endz > 0 else i + 80].decode("utf-8", "replace")
            L.append(f"  {hex(va0 + i)} [{nm}]: {s3[:90]!r}")
            start = i + 1

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate122-out.txt")
outp.write_text("\n".join(L + all_lines), encoding="utf-8", errors="replace")
print("\n".join(L))
print(f"\nSAVED {len(L) + len(all_lines)} lines -> {outp}")
