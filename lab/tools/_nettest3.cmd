@echo off
echo === DoH cloudflare albert ===
curl -sS -H "accept: application/dns-json" "https://cloudflare-dns.com/dns-query?name=albert.apple.com&type=A"
echo.
echo === DoH google albert ===
curl -sS "https://dns.google/resolve?name=albert.apple.com&type=A"
echo.
echo === DoH cloudflare albert.v.aaplimg.com ===
curl -sS -H "accept: application/dns-json" "https://cloudflare-dns.com/dns-query?name=albert.v.aaplimg.com&type=A"
echo.
echo === retry direct 17.179.124.120 ===
curl -4 -sS -o NUL -w "code:%%{http_code} time:%%{time_total}\n" --connect-timeout 8 https://albert.apple.com/
echo === retry www.apple.com (control) ===
curl -sS -o NUL -w "code:%%{http_code}\n" --connect-timeout 8 https://www.apple.com/
