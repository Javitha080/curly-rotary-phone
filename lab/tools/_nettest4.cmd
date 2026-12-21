@echo off
echo === DoH cloudflare AAAA albert ===
curl -sS -H "accept: application/dns-json" "https://cloudflare-dns.com/dns-query?name=albert.apple.com&type=AAAA"
echo.
echo === DoH google AAAA albert ===
curl -sS "https://dns.google/resolve?name=albert.apple.com&type=AAAA"
echo.
echo === curl albert.v.aaplimg.com (same IP, diff SNI) ===
curl -4 -sS -o NUL -w "code:%%{http_code} time:%%{time_total} ip:%%{remote_ip}\n" --connect-timeout 8 https://albert.v.aaplimg.com/
echo === port 80 albert ===
curl -4 -sS -o NUL -w "code:%%{http_code} time:%%{time_total}\n" --connect-timeout 8 http://albert.apple.com/
echo === control: another apple CDN (updates) ===
curl -sS -o NUL -w "code:%%{http_code}\n" --connect-timeout 8 https://updates.cdn-apple.com/
