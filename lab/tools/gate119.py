"""gate119 -- what data does handleActivationInfoWithSession pass to
validateActivationDataSignature, and what exactly is signed?

Dumps:
  [A] 0x10032f450..0x10032f780  (after _getSessionActivationRecordFromData
      call @0x10032f4b4 -> find msgSend to validate / block creation)
  [B] resolve selref for "validateActivationDataSignature:activationSignature:
      withError:" -> stub -> all callers (msgSend sites)
  [C] same for "handleActivationInfoWithSession:activationSignature:
      completionBlock:" -> callers (who feeds it data+sig)

Evidence: lab/logs/gate119-out.txt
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


def decode_ptr(val: int) -> int:
    return (val & 0xFFFFFFFF) | 0x100000000


def cstr_at(va: int, maxlen: int = 200) -> str | None:
    o = m.vm_to_off(va)
    if o is None:
        return None
    end = data.index(b"\x00", o, o + maxlen)
    try:
        return data[o:end].decode("utf-8")
    except Exception:  # noqa: BLE001
        return None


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
        elif ins.mnemonic in ("str", "stp", "stur", "strb", "strh"):
            note += "  ; **STORE**"
        out.append(f"    {hex(cur)}: {ins.mnemonic} {ins.op_str}{note}")
        cur += 4
    out.append("")
    return out


all_lines: list[str] = []
all_lines += window(0x10032F450, 0x10032F780,
                    "handleActivationInfoWithSession body")

# [B/C] find selrefs: scan __objc_methname for the selectors, then
# __objc_selrefs for pointers to them, then stubs loading those selrefs.
def section_range(segname: str, sectname: str):
    for s in m.sections if hasattr(m, "sections") else []:
        pass
    # fallback: use m.segments?  sections live in m.sections usually
    return None


# find methname addresses
targets = [
    b"validateActivationDataSignature:activationSignature:withError:\x00",
    b"handleActivationInfoWithSession:activationSignature:completionBlock:\x00",
]
methname_hits: dict[bytes, int] = {}
for sect in m.sections:
    if sect["name"] == "__objc_methname":
        va0 = sect["addr"]
        sz = sect["size"]
        o = m.vm_to_off(va0)
        blob = data[o:o + sz]
        for t in targets:
            i = blob.find(t)
            if i >= 0:
                methname_hits[t] = va0 + i

L = []
L.append("[B/C] methname hits:")
for t, va in methname_hits.items():
    L.append(f"  {t[:-1].decode()} @ {hex(va)}")

# scan selrefs for pointers to these methnames
selref_hits: dict[int, int] = {}  # selref slot VA -> methname VA
for sect in m.sections:
    if sect["name"] == "__objc_selrefs":
        va0 = sect["addr"]
        sz = sect["size"]
        o = m.vm_to_off(va0)
        for off in range(0, sz, 8):
            v = struct.unpack_from("<Q", data, o + off)[0]
            dv = (v & 0xFFFFFFFF) | 0x100000000 if v > 0xFFFFFFFF else v
            for t, mva in methname_hits.items():
                if dv == mva:
                    selref_hits[va0 + off] = mva

L.append("[B/C] selref slots:")
for slot, mva in selref_hits.items():
    L.append(f"  slot {hex(slot)} -> {hex(mva)}")

# find objc stubs that load these selrefs (adrp xN,page; ldr xN,[xN,#off])
stubs: dict[int, int] = {}  # stub VA -> selref slot
for sect in m.sections:
    if sect["name"] == "__objc_stubs":
        va0 = sect["addr"]
        sz = sect["size"]
        cur = va0
        while cur < va0 + sz:
            o = m.vm_to_off(cur)
            if o is None:
                break
            page = None
            slot = None
            for k in range(6):
                ins = next(iter(md.disasm(data[o + 4 * k:o + 4 * k + 4],
                                          cur + 4 * k)), None)
                if ins is None:
                    break
                ops = [x.strip() for x in ins.op_str.split(",")]
                if ins.mnemonic == "adrp" and len(ops) > 1 and \
                        ops[1].startswith("#0x"):
                    if k == 0:
                        page = int(ops[1][1:], 16)
                    else:
                        page = None
                elif ins.mnemonic == "ldr" and page is not None and \
                        "[" in ins.op_str:
                    inner = ins.op_str.split("[")[1].split("]")[0]
                    parts = [q2.strip() for q2 in inner.split(",")]
                    if parts[0] == ops[0] and len(parts) == 2 and \
                            parts[1].startswith("#0x"):
                        cand = page + int(parts[1].lstrip("#"), 16)
                        if cand in selref_hits:
                            slot = cand
            if slot is not None:
                stubs[cur] = slot
            cur += 4

L.append("[B/C] objc stubs loading those selrefs:")
for sva, slot in stubs.items():
    L.append(f"  stub {hex(sva)} -> slot {hex(slot)} "
             f"({name_at(sva)})")

# find bl to those stubs
L.append("[B/C] bl callers of those stubs:")
for sva in stubs:
    cs = []
    for seg in m.segments:
        nm2 = seg.get("segname") or seg.get("name") or ""
        if nm2 != "__TEXT_EXEC":
            continue
        va0 = seg.get("vmaddr")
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
                    if t == sva:
                        cs.append(ins.address)
            cur += 0x8000
    for c in cs:
        L.append(f"  {hex(c)} -> stub {hex(sva)}  ({name_at(c)})")

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate119-out.txt")
outp.write_text("\n".join(L + all_lines), encoding="utf-8", errors="replace")
print("\n".join(L))
print(f"\nSAVED {len(L) + len(all_lines)} lines -> {outp}")
