@echo off
REM albert-retry: poll albert.apple.com every 90s; on success, signal ready.
REM Runs up to 40 times (~1h). Output: lab/logs/albert-retry.log
setlocal
set LOG=lab\logs\albert-retry.log
echo [%date% %time%] retry loop start > "%LOG%"
for /l %%i in (1,1,40) do (
  echo [%date% %time%] attempt %%i >> "%LOG%"
  curl -4 -sS -o NUL -w "  code:%%{http_code} time:%%{time_total}\n" --connect-timeout 10 https://albert.apple.com/deviceservices/drmHandshake >> "%LOG%" 2>&1
  findstr /c:"code:200" /c:"code:400" /c:"code:405" /c:"code:411" /c:"code:415" "%LOG%" >nul 2>&1
  if not errorlevel 1 (
    echo [%date% %time%] ALBERT REACHABLE >> "%LOG%"
    echo READY > lab\logs\albert-ready.flag
    exit /b 0
  )
  ping -n 91 127.0.0.1 >nul
)
echo [%date% %time%] retry loop exhausted >> "%LOG%"
exit /b 1
