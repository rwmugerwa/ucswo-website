@echo off
echo ========================================
echo    UCSWO BACKUP - AUTO PATH DETECT
echo ========================================

set BACKUP_DIR=D:\UCSWO\website-backup
set TIMESTAMP=%date:~-4,4%-%date:~-10,2%-%date:~-7,2%_%time:~0,2%-%time:~3,2%

echo Finding website directory...
echo.

:: Try different possible locations
if exist "index.html" (
    set SOURCE=.
    echo ✅ Found website in current directory
    goto :backup
)

if exist "%USERPROFILE%\OneDrive\Desktop\website\ucswo web\index.html" (
    set SOURCE=%USERPROFILE%\OneDrive\Desktop\website\ucswo web
    echo ✅ Found website in OneDrive Desktop
    goto :backup
)

if exist "%USERPROFILE%\Desktop\website\ucswo web\index.html" (
    set SOURCE=%USERPROFILE%\Desktop\website\ucswo web
    echo ✅ Found website in regular Desktop
    goto :backup
)

echo ❌ Could not find website files!
echo Please run this script from your website folder
pause
exit /b 1

:backup
echo Source: %SOURCE%
echo Backup: %BACKUP_DIR%\backup_%TIMESTAMP%
echo.

echo Creating backup folder...
if not exist "%BACKUP_DIR%" mkdir "%BACKUP_DIR%"

echo Starting backup...
robocopy "%SOURCE%" "%BACKUP_DIR%\backup_%TIMESTAMP%" *.html *.css *.js *.json *.md /E /COPY:DAT /R:3 /W:10 /XF node_modules .git

echo.
if %ERRORLEVEL% LEQ 7 (
    echo ✅ BACKUP SUCCESSFUL: %TIMESTAMP%
    echo Backup created at: %BACKUP_DIR%\backup_%TIMESTAMP%
) else (
    echo ❌ BACKUP HAD ISSUES: %TIMESTAMP%
)

echo.
echo ========================================
pause