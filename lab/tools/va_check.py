import pathlib, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data

va = 0x1003bcfae
off = m.vm_to_off(va)
print(f"vm_to_off({va:#x}) = {off and hex(off)}")
print(f"bytes there: {data[off:off+80]!r}")

i = data.find(b"Failed to verify account token signature")
print(f"find('Failed to verify...') = {i:#x}")

j = data.find(b"verify_activation_record_certificates")
print(f"find('verify_activation_record_certificates') = {j:#x}  bytes: {data[j:j+60]!r}")

print("segments:")
for s in m.segments:
    print(f"  {s['name']:16} vm={s['vmaddr']:#x}+{s['vmsize']:#x} file={s['fileoff']:#x}+{s['filesize']:#x}")
