@echo off
REM CRMS Frontend - GitHub Setup Helper
REM This script helps set up the GitHub repository

echo.
echo ========================================
echo CRMS Frontend - GitHub Repository Setup
echo ========================================
echo.

set /p GITHUB_USERNAME="Enter your GitHub username: "
set /p REPO_NAME="Enter repository name (default: carrental-frontend): "

if "%REPO_NAME%"=="" (
    set "REPO_NAME=carrental-frontend"
)

echo.
echo ========================================
echo Configuration:
echo   GitHub Username: %GITHUB_USERNAME%
echo   Repository Name: %REPO_NAME%
echo   Repository URL: https://github.com/%GITHUB_USERNAME%/%REPO_NAME%.git
echo ========================================
echo.

pause
echo Updating Git remote...

REM Remove old remote
git remote remove origin 2>nul

REM Add new remote
git remote add origin https://github.com/%GITHUB_USERNAME%/%REPO_NAME%.git

echo.
echo Verifying remote configuration...
git remote -v

echo.
echo ========================================
echo Next Steps:
echo 1. Create repository on GitHub at:
echo    https://github.com/new
echo    - Name: %REPO_NAME%
echo    - Description: Car Rental Management System - Frontend with Docker
echo    - Do NOT initialize with README or .gitignore
echo 2. After creating, push your code:
echo    git push -u origin main
echo    git push -u origin feature/add-docker
echo ========================================
echo.

pause
