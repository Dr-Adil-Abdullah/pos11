@echo off
rem Build the self-contained Area11 folder and install it on this PC.
rem Does not require Inno Setup. Shop data remains in C:\ProgramData\Area11.
setlocal
cd /d "%~dp0.."

echo.
echo   Building the current Area11 package, then starting its installer...
echo   Shop data in C:\ProgramData\Area11 is not modified.
echo.
call "%~dp0MAKE-INSTALLER.cmd" <nul
if errorlevel 1 exit /b 1
if not exist "dist\Area11-setup\INSTALL-AREA11.cmd" (
    echo [X] Installer folder was not created.
    exit /b 1
)

echo.
echo   Starting the installer. Approve the Windows administrator prompt.
call "dist\Area11-setup\INSTALL-AREA11.cmd"
if errorlevel 1 exit /b 1
echo.
echo   Installation finished. Open Area11 from its desktop or Start-menu icon.
endlocal
exit /b 0
