@echo off
setlocal

set SRC=%~dp0TFCryptView.dll
if not exist "%SRC%" (
    echo ERROR: TFCryptView.dll not found next to install.bat.
    echo Please extract all files from the download before running install.bat.
    pause
    exit /b 1
)

REM Locate Notepad++ x64 installation directory
set NPP_DIR=
if exist "%ProgramFiles%\Notepad++\notepad++.exe" (
    set NPP_DIR=%ProgramFiles%\Notepad++
) else (
    for /f "tokens=2,*" %%A in ('reg query "HKLM\SOFTWARE\Notepad++" /ve 2^>nul') do set NPP_DIR=%%B
)

if not defined NPP_DIR (
    echo Could not find Notepad++ (x64) automatically.
    set /p NPP_DIR=Enter your Notepad++ folder path: 
)

if not exist "%NPP_DIR%\notepad++.exe" (
    echo ERROR: notepad++.exe not found in "%NPP_DIR%".
    pause
    exit /b 1
)

set DST_DIR=%NPP_DIR%\plugins\TFCryptView
set DST=%DST_DIR%\TFCryptView.dll

net session >nul 2>&1
if errorlevel 1 (
    echo Requesting Administrator privileges to install plugin...
    powershell -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

if not exist "%DST_DIR%" mkdir "%DST_DIR%"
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
