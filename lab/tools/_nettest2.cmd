@echo off
echo === retry curl albert (ipv4) ===
curl -4 -sS -o NUL -w "code:%%{http_code} time:%%{time_total} ip:%%{remote_ip}\n" --connect-timeout 20 https://albert.apple.com/deviceservices/drmHandshake
echo === traceroute first hops ===
tracert -d -h 6 -w 2000 17.179.124.120
echo === firewall rules mentioning albert/apple ===
netsh advfirewall firewall show rule name=all dir=out | findstr /i "albert apple 17.179" 
echo === existing outbound block rules ===
netsh advfirewall firewall show rule name=all dir=out status=enable | findstr /i "block"
