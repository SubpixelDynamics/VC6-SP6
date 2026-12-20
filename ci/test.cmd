@echo off
setlocal
call "%~dp0..\activate.cmd" || exit /b 1
python "%~dp0verify.py" || exit /b 1
if not exist "%CIFVSDIR%\build" mkdir "%CIFVSDIR%\build" || exit /b 1
pushd "%CIFVSDIR%\build" || exit /b 1
for %%R in (MT MD) do (
    cl /nologo /O2 /GX /%%R "%~dp0smoke.cpp" /Fesmoke%%R.exe || goto fail
    smoke%%R.exe || goto fail
)
popd
exit /b 0
:fail
popd
exit /b 1
