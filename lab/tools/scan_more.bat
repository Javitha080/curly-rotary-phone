@echo off
cd /d "C:\Users\Xe0n0\Downloads\Compressed\skip reaserch"
set OUT=C:\Users\Xe0n0\.local\share\opencode\shell\08a04dd86dd8b7dc993cccf7212acbb5e46d8728\sh_260b097da001TpwaPT8zTdr4Wo.out
echo ==== screenshot ====
python lab\tools\scan_out.py "%OUT%" "Screenshot|screenshot|TakeScreenshot|screen shot" 60
echo ==== home-press ====
python lab\tools\scan_out.py "%OUT%" "home button|HomeButtonPress|_handleHomeButton|handleHomeButton|dismiss.*Setup|Setup.*dismiss|Buddy.*dismiss|dismiss.*Buddy" 80
