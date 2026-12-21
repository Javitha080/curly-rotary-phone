import pathlib, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

print("segments:", [(s.get('segname'), hex(s.get('vmaddr',0)), hex(s.get('filesize',0))) for s in m.segments][:12])

TARGET = 0x1003f4088  # cfstring 'HandleActivationInfoRequest'
segs = [s for s in m.segments if (s.get("vmaddr") or 0) >= 0x100000000 and s.get("filesize")]
print("scan segs:", [(s.get('segname'), hex(s['vmaddr']), hex(s['filesize'])) for s in segs])

refs = []
n_ins = 0
for text in segs:
    t_va, t_fo, t_sz = text["vmaddr"], text["fileoff"], text["filesize"]
    blob = data[t_fo:t_fo + t_sz]
    regs = {}
    for ins in md.disasm(blob, t_va):
        n_ins += 1
        if ins.mnemonic == "adrp":
            try:
                regs[ins.op_str.split(",")[0].strip()] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                pass
        elif ins.mnemonic == "add":
            p = [x.strip() for x in ins.op_str.split(",")]
            if len(p) >= 3 and p[1] in regs and p[2].startswith("#"):
                try:
                    v = regs[p[1]] + int(p[2][1:], 16)
                except Exception:
                    continue
                if v == TARGET:
                    refs.append((text.get('segname'), ins.address))
print("ins decoded:", n_ins)
print("refs:", [(s, hex(a)) for s, a in refs])

# also: raw scan for any adrp whose page is 0x1003f4000
pages = []
for text in segs:
    t_va, t_fo, t_sz = text["vmaddr"], text["fileoff"], text["filesize"]
    blob = data[t_fo:t_fo + t_sz]
    for ins in md.disasm(blob, t_va):
        if ins.mnemonic == "adrp" and "0x1003f4000" in ins.op_str:
            pages.append((text.get('segname'), hex(ins.address), ins.op_str))
print("adrp-to-0x1003f4000:", pages[:20], "count", len(pages))
