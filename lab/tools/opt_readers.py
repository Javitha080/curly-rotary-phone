"""Scan for readers of key option/record const slots in mobileactivationd:
FactoryActivation(opt 0x438, record 0xa08), UseFactoryCertificates 0x6a0,
UseQACertificates 0x698, SkipUCRTValidation 0x6b0, SkipActivationRandomnessCheck 0x6b8,
SkipCertificateValidation 0x460, DisableHactivation 0x850, UseReverseProxy 0x690,
SOCKSProxyHost 0x4f0, SOCKSProxyPort 0x4f8, SessionOverrideURL 0x730,
ActivationOverrideURL 0x738 -> enclosing funcs (pacibsp boundary)."""
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
data = BIN.read_bytes()
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

TARGETS = {
    0x438: 'FactoryActivation(opt)',
    0xa08: 'FactoryActivation(rec)',
    0x6a0: 'UseFactoryCertificates',
    0x698: 'UseQACertificates',
    0x6b0: 'SkipUCRTValidation',
    0x6b8: 'SkipActivationRandomnessCheck',
    0x460: 'SkipCertificateValidation',
    0x850: 'DisableHactivation',
    0x690: 'UseReverseProxy',
    0x4f0: 'SOCKSProxyHost',
    0x4f8: 'SOCKSProxyPort',
    0x730: 'SessionOverrideURL',
    0x738: 'ActivationOverrideURL',
    0x6a8: 'UseEnhancedValidation',
    0x600: 'FactoryActivation(cmd?)',  # 0x1003d1600 is CreateVMHost... check
}

def rv(va, n):
    fo = va - TEXT
    if fo < 0 or fo + n > len(data):
        return b''
    return data[fo:fo+n]

# find function starts: pacibsp bytes 0x7f 0x23 0x03 0xd5
starts = []
o0 = 0
for off in range(0, min(len(data), 0x400000) - 4, 4):
    if data[off:off+4] == b"\x7f\x23\x03\xd5":
        starts.append(TEXT + off)

def func_start(anchor):
    lo, hi = 0, len(starts)
    best = None
    while lo < hi:
        mid = (lo + hi) // 2
        if starts[mid] <= anchor:
            best = starts[mid]
            lo = mid + 1
        else:
            hi = mid
    return best

hits = {k: [] for k in TARGETS}
for off4 in range(0, 0x3D0000 - 4, 4):
    w = struct.unpack_from("<I", data, off4)[0]
    if (w & 0x9F000000) != 0x90000000:
        continue
    rd = w & 0x1F
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    page = ((TEXT + off4) & ~0xFFF) + (imm << 12)
    if page != 0x1003D1000:
        continue
    va = TEXT + off4
    for k in range(1, 6):
        a = va + 4 * k
        w2 = struct.unpack_from("<I", data, a - TEXT)[0]
        if (w2 & 0xFFC00000) == 0x91000000 and (w2 & 0x1F) == rd:
            imm12 = (w2 >> 10) & 0xFFF
            if (w2 >> 22) & 1:
                imm12 <<= 12
            tgt = page + imm12
            off_slot = tgt - 0x1003D1000
            if off_slot in TARGETS and off_slot in hits:
                hits[off_slot].append((va, a, func_start(a)))
            break
        if (w2 & 0xFFC00000) == 0xF9400000 and (w2 & 0x1F) == rd:
            off12 = ((w2 >> 10) & 0xFFF) << 3
            tgt = page + off12
            off_slot = tgt - 0x1003D1000
            if off_slot in TARGETS and off_slot in hits:
                hits[off_slot].append((va, a, func_start(a)))
            break
        if (w2 & 0xFC000000) in (0x94000000, 0x14000000):
            break

for off_slot, name in sorted(TARGETS.items(), key=lambda kv: kv[1]):
    lst = hits.get(off_slot, [])
    print(f"\n{name} (slot {0x1003D1000+off_slot:#x}): {len(lst)} readers")
    for ad, use, fs in lst[:12]:
        print(f"    use {use:#x}  func {fs and hex(fs)}")
