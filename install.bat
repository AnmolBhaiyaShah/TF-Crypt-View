@echo off
setlocal EnableExtensions
cd /d "%~dp0"

set "SRC=%~dp0TFCryptView.dll"
if exist "%SRC%" goto found_src
echo ERROR: TFCryptView.dll not found next to install.bat.
echo Please extract all files from the download before running install.bat.
pause
exit /b 1

:found_src
REM Locate Notepad++ x64 installation directory
set "NPP_DIR="
if exist "%ProgramFiles%\Notepad++\notepad++.exe" set "NPP_DIR=%ProgramFiles%\Notepad++"
if defined NPP_DIR goto found_npp

for /f "tokens=2,*" %%A in ('reg query "HKLM\SOFTWARE\Notepad++" /ve 2^>nul ^| findstr /I "REG_SZ"') do set "NPP_DIR=%%B"
if defined NPP_DIR goto found_npp

echo Could not find Notepad++ ^(x64^) automatically.
set /p "NPP_DIR=Enter your Notepad++ folder path: "

:found_npp
REM Strip any surrounding quotes the user may have pasted
set "NPP_DIR=%NPP_DIR:"=%"
if exist "%NPP_DIR%\notepad++.exe" goto valid_npp
echo ERROR: notepad++.exe not found in "%NPP_DIR%".
pause
exit /b 1

:valid_npp
set "DST_DIR=%NPP_DIR%\plugins\TFCryptView"
set "DST=%DST_DIR%\TFCryptView.dll"

net session >nul 2>&1
if not errorlevel 1 goto do_install

echo Requesting Administrator privileges to install plugin...
set "_TF_INSTALLER=%~f0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath $env:_TF_INSTALLER -Verb RunAs"
exit /b

:do_install
if not exist "%DST_DIR%" mkdir "%DST_DIR%"
if not exist "%DST_DIR%" (
    echo ERROR: Could not create folder "%DST_DIR%".
    pause
    exit /b 1
)

copy /Y "%SRC%" "%DST%" >nul
if errorlevel 1 (
    echo ERROR: Copy failed. Close Notepad++ if it is running and try again.
    pause
    exit /b 1
)

echo.
echo Installed successfully to:
echo   %DST%
echo.
echo Restart Notepad++ to load "TF Crypt View" under the Plugins menu.
echo Press Ctrl+T to toggle the decrypted side panel.
pause
