"""gate37 - the embedded activation-record root certificate.

`_iPhoneActivationPEM` / `_iPhoneActivationPEMLen` hold an OpenSSL "bag" with
one certificate.  `_copyRootCertificate` loads it, and that function is called
by `_verify_activation_record_certificates`.  Dump the PEM, parse it, check
for a private key, and list the call sites.
"""
from __future__ import annotations

import pathlib
import re
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import capstone  # noqa: E402
import macho_tool as M  # noqa: E402

from cryptography import x509  # noqa: E402

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
PEM_VA = 0x100353F48
LEN_VA = 0x100354528
COPY_ROOT = 0x10031125C

m = M.MachO(str(BIN))
data = m.data
off = m.vm_to_off(PEM_VA)
len_off = m.vm_to_off(LEN_VA)
n = int.from_bytes(data[len_off:len_off + 4], "little")
blob = data[off:off + n]
print(f"[*] {PEM_VA:#x} len field = {n} ({n:#x}); section {m.section_of(PEM_VA)}")
print(f"[*] BEGIN blocks: {blob.count(b'-----BEGIN')}; "
      f"private-key marker: {b'PRIVATE' in blob}")
print(f"[*] bag header: {blob[:120].decode('ascii', 'replace').splitlines()[0]!r}")

text = blob.decode("ascii", "replace")
pem = re.search(r"-----BEGIN CERTIFICATE-----.*?-----END CERTIFICATE-----", text, re.S)
assert pem, "no certificate"
cert = x509.load_pem_x509_certificate(pem.group(0).encode())
print("\n=== certificate ===")
print("  subject     :", cert.subject.rfc4514_string())
print("  issuer      :", cert.issuer.rfc4514_string())
print("  serial      :", cert.serial_number)
print("  notBefore   :", cert.not_valid_before_utc)
print("  notAfter    :", cert.not_valid_after_utc)
print("  signature   :", cert.signature_algorithm_oid.dotted_string)
print("  public key  :", type(cert.public_key()).__name__,
      getattr(cert.public_key(), "key_size", ""))
print("  self-signed :", cert.subject == cert.issuer)
print("  expired     :", cert.not_valid_after_utc.year < 2026)

print("\n=== call sites of _copyRootCertificate ===")
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True
seg = [s for s in m.segments if s["name"] == "__TEXT"][0]
for ins in md.disasm(data[seg["fileoff"]:seg["fileoff"] + seg["filesize"]], seg["vmaddr"]):
    if ins.mnemonic == "bl" and ins.op_str.startswith("#"):
        if int(ins.op_str.lstrip("#"), 16) == COPY_ROOT:
            print(f"  {ins.address:#x}  {m.symbol_at(ins.address)}")
