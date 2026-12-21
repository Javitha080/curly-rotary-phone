# Payloads

Files here are served by `lab/tools/http_payload_server.py` at
`http://<PC-LAN-IP>:8001/<name>`.

Keep test artifacts small and identifiable. The server logs every request to
`lab/logs/http-*.jsonl`, including headers and body hash, so a request from the
phone is provable.

Suggested naming:

- `stage1-<purpose>.epub` — a readable EPUB/zip marker file
- `stage2-<purpose>.sqlite` — the `BLDatabaseManager.sqlite` template target
- `stage3-<purpose>.sqlite` — the `downloads.28.sqlitedb` template target
- `marker-<purpose>.txt` — simplest possible fetch test

Never point a payload at a host you do not control.

## `r1nderpest-26.1/` and `r1nderpest-26.1-alt/`

Downloaded copies of the third-party payload served for `prd=iPhone13,2&ver=26.1`, kept as
evidence for `docs/11-six-write-chain.md`. They are not for serving.

| File | What it is |
|---|---|
| `fixedfile` | ZIP: `Caches/mimetype` + `Caches/com.apple.MobileGestalt.plist` (78 `CacheExtra`, build `23B85`) |
| `belliloveu.png` | `BLDatabaseManager.sqlite` with the `ZDOWNLOADID` traversal |
| `apllefuckedhhh.png` | `downloads.28.sqlitedb`, four `asset` rows, three fetching `badfile.plist` |
| `badfile.plist` | iTunesMetadata document whose `asset-url` is the same traversal |

Both directories were requested with synthetic serial/GUID values; no device identifiers were
sent to the third-party host.

