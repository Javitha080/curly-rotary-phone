@echo off
echo === DNS ===
nslookup albert.apple.com
echo === CURL albert ===
curl -sS -o NUL -w "code:%%{http_code} time:%%{time_total}\n" --connect-timeout 15 https://albert.apple.com/deviceservices/drmHandshake
echo === CURL apple ===
curl -sS -o NUL -w "code:%%{http_code} time:%%{time_total}\n" --connect-timeout 10 https://www.apple.com/
echo === TCP test 17.179.124.120:443 ===
powershell -Command "$t = Test-NetConnection -ComputerName 17.179.124.120 -Port 443 -WarningAction SilentlyContinue; Write-Host ('TcpTestSucceeded: ' + $t.TcpTestSucceeded + ' PingSucceeded: ' + $t.PingSucceeded)"
