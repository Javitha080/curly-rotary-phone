@echo off
set JAVA_HOME=C:\Program Files\Java\jdk-21.0.11
cd /d "C:\Users\Xe0n0\Downloads\Compressed\skip reaserch"
D:\Pentesting\ghidra_12.1.4_PUBLIC\support\analyzeHeadless.bat D:\Pentesting\rea\tmp\opencode\ghidra-projects ma -process mobileactivationd -noanalysis -scriptPath D:\Pentesting\rea\tmp\opencode\ghidra-scripts -postScript DecompAt.java 0x1002f2518+0x1002f2540+0x1002f2568+0x1002f2590+0x1002f25b8+0x10033ca74+0x10033cb94 "C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\decomp" reg
