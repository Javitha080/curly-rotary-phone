"""gate99 -- (c) wrapper ASM (how &LAB is stored), (d) -42928 search,
(a) reverse-bl BFS from crypto bridge fns up to known territory.

(c) dump 0x100340d54..0x100340ea0 + 0x1003413b8..0x100341500
(d) movz imm16 in {0x5850 (-42928 low), 0x586b (-42901 low)} across TEXT
(a) callers of {0x1002ede60, 0x1002ee514, 0x1002ee3c0, 0x1002ed908,
    0x1002edfc0, 0x1002ee660} -> their callers, depth 5; stop-print at
    known gate90 nodes; also flag any node inside dispatcher regions.

Evidence: lab/disasm/wrapper99.asm + lab/logs/gate99-out.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys
from collections import deque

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

KNOWN = {0x1002D9D30, 0x1002DA638, 0x1002F8548, 0x100303A10, 0x1002F21D4,
         0x1002D8B38, 0x1002FAC9C, 0x100304C9C, 0x100324014, 0x1002FEF74,
         0x100325068, 0x1002FCE30, 0x1002EDFC0, 0x1002EE660}
CLUSTER = lambda t: (  # noqa: E731
    0x1001A7E88 <= t < 0x1001A9000 or 0x1001EF500 <= t < 0x1001F0B00
    or 0x1002868AC <= t < 0x100289000 or 0x1002D3F00 <= t < 0x1002D4500
    or 0x1002AA700 <= t < 0x1002AAB00)


def stub_got(tva: int) -> str | None:
    try:
        regs: dict[str, int] = {}
        for k in range(4):
            va = tva + 4 * k
            o = m.vm_to_off(va)
            if o is None:
                return None
            ins = next(iter(md.disasm(data[o:o + 4], va)), None)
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


def enclosing(va: int) -> int:
    p = va
    for _ in range(0x4000):
        o = m.vm_to_off(p)
        if o is None:
            break
        w = struct.unpack_from("<I", data, o)[0]
        if w in (0xD503233F, 0xD503237F):
            return p
        p -= 4
    return 0


def cstr(va: int, n: int = 120) -> str:
    try:
        o = m.vm_to_off(va)
        e = data.index(b"\x00", o)
        s = data[o:e][:n].decode("utf-8", "replace")
        return s if all(32 <= ord(c) < 127 for c in s) else ""
    except Exception:  # noqa: BLE001
        return ""


def win(va: int, n: int) -> list[str]:
    rows = []
    adrp: dict[str, int] = {}
    for k in range(n):
        o = m.vm_to_off(va + 4 * k)
        if o is None:
            break
        ins = next(iter(md.disasm(data[o:o + 4], va + 4 * k)), None)
        if ins is None:
            rows.append(f"{hex(va+4*k)}: ???")
            continue
        note = ""
        ops = [x.strip() for x in ins.op_str.split(",")]
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp:
            page = adrp[ops[0]] + int(ops[2][1:], 16)
            s = cstr(page)
            note = f"  ; STR '{s}'" if s else f"  ; ptr {hex(page)}"
        elif ins.mnemonic == "bl":
            tt = int(ins.op_str.lstrip("#"), 16)
            nm = stub_got(tt)
            note = f"  ; -> {nm}" if nm else f"  ; -> {hex(tt)}"
        elif ins.mnemonic in ("braa", "blraa", "braaz", "blraaz", "br", "blr",
                              "pacia", "pacib", "paciasp", "paciaz", "pacibz"):
            note = "  ; *** PAC ***"
        elif ins.mnemonic.startswith("b") or ins.mnemonic in ("cbz", "cbnz"):
            try:
                note = f"  ; -> {int(ins.op_str.split('#')[-1], 16):#x}"
            except Exception:  # noqa: BLE001
                pass
        rows.append(f"{hex(va+4*k)}: {ins.mnemonic:8s} {ins.op_str}{note}")
    return rows


# ---- (c) wrapper ASM ----
asm = ["# trampoline 0x100340d54"] + win(0x100340D54, 90)
asm += ["", "# ingest twin 0x1003413b8"] + win(0x1003413B8, 110)

# ---- (d) status search ----
L.append("[d] movz imm16 search:")
for label, imm in (("-42928 low 0x5850", 0x5850),
                   ("-42901 low 0x586b", 0x586B)):
    va = TSTART
    hits = []
    while va < TEND:
        o = m.vm_to_off(va)
        if o is None:
            va += 4
            continue
        w = struct.unpack_from("<I", data, o)[0]
        if (w & 0xFF800000) in (0xD2800000, 0x52800000) \
                and ((w >> 5) & 0xFFFF) == imm:
            hits.append(va)
        va += 4
    L.append(f"  {label}: {len(hits)} sites")
    for h in hits[:14]:
        L.append(f"      {hex(h)} encfn {hex(enclosing(h))}")

# ---- (a) reverse-bl BFS ----
L.append("[a] reverse-bl BFS from crypto bridge:")
# build reverse map lazily: scan TEXT once collecting all bl edges
edges: list[tuple[int, int]] = []
va = TSTART
while va < TEND:
    o = m.vm_to_off(va)
    if o is None:
        va += 4
        continue
    w = struct.unpack_from("<I", data, o)[0]
    if (w & 0xFC000000) == 0x94000000:
        imm = w & 0x3FFFFFF
        if imm & 0x2000000:
            imm -= 0x4000000
        edges.append((va, va + imm * 4))
    va += 4
rev: dict[int, list[int]] = {}
for s, t in edges:
    rev.setdefault(t, []).append(s)
L.append(f"    bl edges: {len(edges)}, distinct targets: {len(rev)}")

SEEDS = [0x1002EDE60, 0x1002EE514, 0x1002EE3C0, 0x1002ED908]
seen: set[int] = set(SEEDS)
q = deque([(s, 0) for s in SEEDS])
tree: list[str] = []
while q:
    node, d = q.popleft()
    if d > 5:
        continue
    callers = rev.get(node, [])
    enc = enclosing(node)
    mark = ("KNOWN" if node in KNOWN else
            "CLUSTER!" if CLUSTER(node) else
            "crypto" if 0x100340000 <= node < 0x10034B000 else "")
    tree.append(f"{'  '*d}{hex(node)} enc {hex(enc)} <- "
                f"{len(callers)} bls {mark}")
    for c in callers:
        ce = enclosing(c)
        if ce not in seen:
            seen.add(ce)
            q.append((ce, d + 1))
            tree.append(f"{'  '*(d+1)}caller {hex(c)} enc {hex(ce)}"
                        + (" KNOWN" if ce in KNOWN else
                           " CLUSTER!" if CLUSTER(ce) else ""))
L.extend(tree[:120])
L.append(f"    visited: {len(seen)}")

out1 = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm\wrapper99.asm")
out1.write_text("\n".join(asm), encoding="utf-8", errors="replace")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate99-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines /", len(asm), "asm rows")
for ln in L:
    print(ln[:300])
