@echo off
rem Call from cmd.exe to select this checkout for the current shell.
for %%I in ("%~dp0.") do set "CIFVSDIR=%%~fI"
if not exist "%CIFVSDIR%\VC98\Bin\CL.EXE" exit /b 1
set "PATH=%CIFVSDIR%\VC98\Bin;%CIFVSDIR%\Common\MSDev98\Bin;%PATH%"
set "INCLUDE=%CIFVSDIR%\VC98\Include"
set "LIB=%CIFVSDIR%\VC98\Lib"
exit /b 0
