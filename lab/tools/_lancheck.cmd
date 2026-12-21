@echo off
echo === ping 192.168.8.102 ===
ping -n 2 -w 1000 192.168.8.102
echo === tcp 62078 lockdown ===
powershell -NoProfile -Command "$t=Test-NetConnection -ComputerName 192.168.8.102 -Port 62078 -WarningAction SilentlyContinue; 'TcpTestSucceeded=' + $t.TcpTestSucceeded"
echo === arp ===
arp -a 192.168.8.102
