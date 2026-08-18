@echo off
REM Automatic Git Push Script for Codeforces Solutions

cd /d "%~dp0"

echo Checking for changes...
git status

echo.
echo Adding all changes...
git add .

echo Committing changes...
for /f "tokens=2-4 delims=/ " %%a in ('date /t') do (set mydate=%%c%%a%%b)
for /f "tokens=1-2 delims=/:" %%a in ('time /t') do (set mytime=%%a%%b)
git commit -m "Update: %mydate% %mytime%"

echo Pushing to GitHub...
git push origin master

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ✓ Successfully pushed to GitHub!
) else (
    echo.
    echo ✗ Push failed. Check your connection and try again.
)

pause
