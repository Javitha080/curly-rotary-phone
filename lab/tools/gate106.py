"""gate106 -- BINARY-WIDE writer hunt for session struct+0x58 / +0x60 / +0x68.

Class A: direct str/stp/stur with imm #0x58/#0x60/#0x68 in __TEXT
Class B: `add xD, xM, #0x58` then str/stp through xD (aliased-reg store)
Class C: `add xD, xM, #0x58` then bl with xD in x0..x3 (memcpy-class call;
         flag calls to known READ helper 0x1000045d0 as read)

Group hits by enclosing function; print windows for Class A/B;
Class C grouped by callee. Skip known read fns:
  0x100341874 (compare fn), 0x10034a1d0 (verify-upper), 0x100341aa4

Evidence: lab/logs/gate106-out.txt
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

TEXT = next(s for s in m.segments
            if (s.get("segname") or s.get("name")) == "__TEXT")
TSTART, TEND = TEXT["vmaddr"], TEXT["vmaddr"] + TEXT["filesize"]
READ_HELPER = 0x1000045D0
KNOWN_READ = {0x100341874, 0x10034A1D0, 0x100341AA4, 0x1003413B8, 0x1001EF8B8}


def word(va: int) -> int | None:
    o = m.vm_to_off(va)
    if o is None:
        return None
    return struct.unpack_from("<I", data, o)[0]


def enclosing(va: int, back: int = 0x10000) -> int:
    x = va & ~3
    while x > va - back:
        w = word(x)
        if w is None:
            return 0
        if w in (0xD503233F, 0xD503237F):
            return x
        x -= 4
    return 0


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


def window(va: int, n: int) -> list[str]:
    out = []
    cur = va
    for _ in range(n):
        o = m.vm_to_off(cur)
        if o is None:
            out.append(f"    {hex(cur)}: <gap>")
            cur += 4
            continue
        ins = next(iter(md.disasm(data[o:o + 4], cur)), None)
        if ins is None:
            out.append(f"    {hex(cur)}: .long {hex(struct.unpack_from('<I', data, o)[0])}")
            cur += 4
            continue
        note = ""
        if ins.mnemonic == "bl":
            try:
                t = int(ins.op_str, 16)
                nm = stub_got(t)
                note = f"  ; -> {hex(t)} {nm or ''}"
            except ValueError:
                pass
        out.append(f"    {hex(cur)}: {ins.mnemonic} {ins.op_str}{note}")
        cur += 4
    return out


IMMS = ("#0x58", "#0x60", "#0x68")
hitsA: dict[int, list[tuple[int, str]]] = {}
hitsB: dict[int, list[tuple[int, str, int]]] = {}   # enc -> (addva, dest, storeva)
hitsC: dict[int, list[tuple[int, str, int, int]]] = {}  # enc -> (addva,dest,blva,callee)

va = TSTART
prev: dict[int, tuple[int, str]] = {}  # reg -> (addva, destreg) tracking
track: dict[str, tuple[int, str]] = {}
while va < TEND:
    o = m.vm_to_off(va)
    if o is None:
        va += 4
        continue
    ins = next(iter(md.disasm(data[o:o + 4], va)), None)
    if ins is None:
        va += 4
        continue
    mn, op = ins.mnemonic, ins.op_str

    # Class A
    if mn in ("str", "stp", "stur", "sturh", "sturb") and any(i in op for i in IMMS):
        enc = enclosing(va)
        hitsA.setdefault(enc, []).append((va, f"{mn} {op}"))

    # Class B/C: add #0x58 sites
    if mn == "add" and any(i in op for i in IMMS) and "[" not in op:
        parts = [p.strip() for p in op.split(",")]
        if len(parts) >= 3 and parts[0].startswith(("x", "w")):
            dest = parts[0]
            try:
                immv = int(parts[2].strip().lstrip("#"), 0)
            except ValueError:
                immv = -1
            if immv in (0x58, 0x60, 0x68):
                # forward scan up to 20 ins
                fwd = va
                done = False
                for _ in range(20):
                    fwd += 4
                    fo = m.vm_to_off(fwd)
                    if fo is None:
                        break
                    fi = next(iter(md.disasm(data[fo:fo + 4], fwd)), None)
                    if fi is None:
                        break
                    fm, fo_ = fi.mnemonic, fi.op_str
                    # redefinition without mem access -> stop
                    if fm in ("add", "mov", "ldr", "orr", "sub") and "[" not in fo_ \
                            and fo_.split(",")[0].strip() == dest:
                        break
                    if fm in ("str", "stp", "stur"):
                        pre = fo_.split("[")[0]
                        if dest in pre.split(",")[0]:
                            enc = enclosing(va)
                            hitsB.setdefault(enc, []).append((va, dest, fwd))
                            done = True
                            break
                    if fm == "bl" and dest in ("x0", "x1", "x2", "x3"):
                        try:
                            callee = int(fo_, 16)
                        except ValueError:
                            break
                        enc = enclosing(va)
                        hitsC.setdefault(enc, []).append((va, dest, fwd, callee))
                        done = True
                        break
                _ = done
    va += 4

L.append(f"[A] direct stores with #0x58/#0x60/#0x68: "
         f"{sum(len(v) for v in hitsA.values())} hits in {len(hitsA)} fns")
for enc in sorted(hitsA):
    tag = " (KNOWN-READ)" if enc in KNOWN_READ else ""
    L.append(f"  fn {hex(enc)}{tag}:")
    for va_, txt in hitsA[enc]:
        L.append(f"    {hex(va_)}: {txt}")

L.append(f"[B] add#imm -> store chains: {sum(len(v) for v in hitsB.values())} "
         f"in {len(hitsB)} fns")
for enc in sorted(hitsB):
    tag = " (KNOWN-READ)" if enc in KNOWN_READ else ""
    L.append(f"  fn {hex(enc)}{tag}:")
    for addva, dest, stva in hitsB[enc]:
        L.append(f"    add@{hex(addva)} -> store@{hex(stva)} via {dest}")

L.append(f"[C] add#imm -> bl(arg) chains: {sum(len(v) for v in hitsC.values())} "
         f"in {len(hitsC)} fns")
callee_map: dict[int, list[tuple[int, int]]] = {}
for enc in hitsC:
    for addva, dest, blva, callee in hitsC[enc]:
        callee_map.setdefault(callee, []).append((enc, addva))
for callee in sorted(callee_map):
    tag = " (READ-HELPER)" if callee == READ_HELPER else ""
    items = callee_map[callee]
    L.append(f"  callee {hex(callee)}{tag}: {len(items)} sites; "
             f"fns: {sorted({hex(e) for e, _ in items})[:12]}")

# windows for non-known Class A/B fns in session/ingest-ish range + any class B
L.append("[windows] Class B sites (most promising writer shape):")
for enc in sorted(hitsB):
    for addva, dest, stva in hitsB[enc]:
        L.append(f"  -- fn {hex(enc)} add@{hex(addva)}:")
        L.extend(window(addva - 4, 16))

L.append("[windows] Class A stores in non-known fns 0x100320000..0x100345000:")
shown = 0
for enc in sorted(hitsA):
    if enc in KNOWN_READ:
        continue
    if not (0x100320000 <= enc <= 0x100345000):
        continue
    for va_, txt in hitsA[enc][:4]:
        L.append(f"  -- fn {hex(enc)} @ {hex(va_)}:")
        L.extend(window(va_ - 16, 14))
        shown += 1
        if shown > 40:
            break
    if shown > 40:
        break

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate106-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L[:400]:
    print(ln[:240])
