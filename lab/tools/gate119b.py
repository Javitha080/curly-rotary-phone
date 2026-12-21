"""gate119b -- locate the two selector strings raw (they may live in
__objc_methname of a different segment layout or as Swift/objc name)."""
from __future__ import annotations

import pathlib
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)
m = M.MachO(str(BIN))
d = m.data

for s in ("validateActivationDataSignature",
          "handleActivationInfoWithSession",
          "activationSignature",
          "completionBlock"):
    i = d.find(s.encode())
    print(f"{s}: first offset {i}")
    while i >= 0:
        # map offset -> vm
        vm = None
        for seg in m.segments:
            no = seg.get("fileoff")
            sz = seg.get("filesize") or 0
            if no is not None and no <= i < no + sz:
                vm = seg.get("vmaddr") + (i - no)
                break
        print(f"    off {i} vm {hex(vm) if vm else '?'}")
        i = d.find(s.encode(), i + 1)

# section list for sanity
print("\nsections:")
for seg in m.segments:
    nm = seg.get("segname") or seg.get("name") or ""
    for sect in seg.get("sections", []):
        sn = sect.get("sectname") or ""
        if "objc" in sn or "cstring" in sn:
            print(f"  {nm},{sn} addr={hex(sect.get('addr') or 0)} "
                  f"size={hex(sect.get('size') or 0)}")
