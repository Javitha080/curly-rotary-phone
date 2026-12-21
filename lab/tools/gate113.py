"""gate113 -- the latch site: dump -[MobileActivationDaemon
handleSessionResponse:withError:] 0x1003292c4..0x100329a7c (full), its first
block 0x100329a7c..0x100329cc4, and the echo site in
createTunnel1ActivationInfo block .202 around 0x10032b8d4.

Focus: where kMASessionKeyResponse/kMAServerSessionKey/kMASessionSUInfo/
kMASessionSignaturePublicKey values are STORED (field offsets of which
object) and the echo read-back.

Evidence: lab/logs/gate113-out.txt (full); condensed to stdout.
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


def cfstring_struct(sva: int) -> str:
    ln = qword(sva + 8)
    cp = qword(sva + 16)
    if cp is None:
        return "<gap>"
    cpd = decode_ptr(cp)
    if ln is None or ln > 4096:
        return f"<? isa={hex(qword(sva) or 0)} cp={hex(cp)}>"
    o = m.vm_to_off(cpd)
    if o is None:
        return f"<chars unmapped {hex(cpd)}>"
    raw = data[o:o + ln]
    try:
        return raw.decode("utf-8")
    except Exception:  # noqa: BLE001
        return f"<bin {raw[:24].hex()}>"


# known session-key constants (from symtab)
KEYS = {
    0x1003D1B78: "kMAServerSessionKey",
    0x1003D1B88: "kMASessionKeyRequest",
    0x1003D1B90: "kMASessionKeyResponse",
    0x1003D1B98: "kMASessionSUInfo",
    0x1003D1BA0: "kMASessionPCRTReceipt",
    0x1003D1BA8: "kMASessionCollectionBlob",
    0x1003D1BB0: "kMASessionPCRTCollection",
    0x1003D1BB8: "kMASessionSIKCertification",
    0x1003D1BC0: "kMASessionSigningAttestation",
    0x1003D1BC8: "kMASessionSignaturePublicKey",
    0x1003D1BD0: "kMASessionSignatureKey",
    0x1003D1BD8: "kMASessionIngestBody",
    0x1003D1BE0: "kMASessionSerialNumber",
    0x1003D1BE8: "kMASessionProductType",
    0x1003D1BF0: "kMASessionOSVersion",
    0x1003D1BF8: "kMASessionUDID",
    0x1003D1C00: "kMASessionOSBuild",
    0x1003D1C08: "kMASessionIMEI",
    0x1003D1C10: "kMASessionIMEI2",
    0x1003D1C18: "kMASessionMEID",
    0x1003D1730: "kMASessionOverrideURL",
}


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
            t = adrp[ops[0]]
            if t in KEYS:
                note = f"  ; {KEYS[t]}"
        elif ins.mnemonic == "ldr" and "[" in ins.op_str:
            inner = ins.op_str.split("[")[1].split("]")[0]
            parts = [q2.strip() for q2 in inner.split(",")]
            if parts[0] in adrp:
                base = adrp[parts[0]]
                if len(parts) == 2 and parts[1].startswith("#0x"):
                    base += int(parts[1].lstrip("#"), 16)
                if base in KEYS:
                    note = f"  ; [{hex(base)}] {KEYS[base]}"
                v = qword(base)
                if v and (v & 0x80000000):
                    adrp[ops[0]] = decode_ptr(v)
                else:
                    adrp.pop(ops[0], None)
            else:
                adrp.pop(ops[0], None)
        elif ins.mnemonic == "bl":
            try:
                t = int(ins.op_str, 16)
                note = f"  ; -> {hex(t)} {stub_got(t) or name_at(t)}"
            except ValueError:
                pass
        elif ins.mnemonic in ("str", "stp", "stur", "sturh", "strb", "strh"):
            note += "  ; **STORE**"
        out.append(f"    {hex(cur)}: {ins.mnemonic} {ins.op_str}{note}")
        cur += 4
    out.append("")
    return out


all_lines: list[str] = []
all_lines += window(0x1003292C4, 0x100329A7C, "handleSessionResponse")
all_lines += window(0x100329A7C, 0x100329CC4, "block_invoke")
all_lines += window(0x10032B894, 0x10032B954, "echo-site(.202+0x9b4..)")

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate113-out.txt")
outp.write_text("\n".join(all_lines), encoding="utf-8", errors="replace")
print("SAVED", len(all_lines), "lines")
# condensed: stores, key refs, calls
for ln in all_lines:
    if ("**STORE**" in ln or "kMASession" in ln or "kMAServer" in ln
            or "; ->" in ln or ln.startswith("[")):
        print(ln[:250])
