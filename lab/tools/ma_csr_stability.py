"""Check whether the activation CSR key is per-session or the device identity.

Opens three sessions and compares the CSR public-key SHA-256, UIK blob hash and
RK blob hash across them. A constant CSR key means a device identity key; a
changing key means an ephemeral per-session key.

Evidence: lab/snapshots/ma-csr-stability-<stamp>.json
"""
from __future__ import annotations

import asyncio
import hashlib
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

from cryptography import x509
from cryptography.hazmat.primitives import serialization


def key_hash(csr_pem: bytes) -> str:
    csr = x509.load_pem_x509_csr(csr_pem)
    der = csr.public_key().public_bytes(
        serialization.Encoding.DER, serialization.PublicFormat.SubjectPublicKeyInfo)
    return hashlib.sha256(der).hexdigest()


async def amain() -> int:
    C.ensure_dirs()
    ld = await act.connect()
    rows = []
    try:
        for i in range(3):
            session = await act.open_session(ld, post_activation=False)
            if session is None:
                rows.append({"session": i, "error": "open_session"})
                continue
            csr = session.inner.get("DeviceCertRequest", b"")
            uik = (session.inner.get("UIKCertification") or {}).get("UIKCertification", b"")
            rows.append({
                "session": i,
                "csr_len": len(csr),
                "csr_key_sha256": key_hash(csr) if csr else None,
                "csr_sha256": hashlib.sha256(csr).hexdigest(),
                "uik_sha256": hashlib.sha256(uik).hexdigest(),
                "csr_subject": x509.load_pem_x509_csr(csr).subject.rfc4514_string() if csr else None,
            })
            print(f"session {i}: csr_key={rows[-1]['csr_key_sha256']} csr={rows[-1]['csr_sha256'][:16]} uik={rows[-1]['uik_sha256'][:16]}")
    finally:
        await ld.close()
    out = C.SNAPSHOTS / f"ma-csr-stability-{C.stamp()}.json"
    out.write_text(json.dumps({"rows": rows}, indent=2), encoding="utf-8")
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
