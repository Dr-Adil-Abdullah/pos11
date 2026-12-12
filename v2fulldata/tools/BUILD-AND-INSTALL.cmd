@echo off
rem Build the current self-contained setup and install it on this PC.
rem Requires the .NET 10 SDK and Inno Setup 6; shop data remains in ProgramData.
setlocal
cd /d "%~dp0.."

echo.
echo   Building the current Area11 setup, then opening its installer...
echo   Shop data in C:\ProgramData\Area11 is not modified.
echo.
call "%~dp0MAKE-SETUP.cmd" <nul
if errorlevel 1 exit /b 1

set "APPVER="
for /f tokens^=2^ delims^=^" %%V in ('findstr /c:"public const string Version" "dotnet\Area11.Core\Utils\BuildInfo.cs"') do set "APPVER=%%V"
if not defined APPVER (
    echo [X] Could not read the current app version.
    exit /b 1
)
if not exist "dist\Area11-Setup-v%APPVER%.exe" (
    echo [X] Setup file was not created: dist\Area11-Setup-v%APPVER%.exe
    exit /b 1
)

echo.
echo   Starting Area11-Setup-v%APPVER%.exe. Approve the Windows prompt to install.
start /wait "" "dist\Area11-Setup-v%APPVER%.exe"
if errorlevel 1 exit /b 1
echo.
echo   Installation finished. Open Area11 from its desktop or Start-menu icon.
endlocal
exit /b 0
