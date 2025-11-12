@echo off
setlocal enabledelayedexpansion
echo ========================================
echo  Prepare for Cloud Deployment
echo ========================================
echo.

echo This script will help you prepare your project for deployment.
echo.

REM Check if Git is installed
where git >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [INFO] Git is not installed.
    echo.
    echo To use GitHub deployment (recommended):
    echo   1. Download Git from: https://git-scm.com/download/win
    echo   2. Install it
    echo   3. Run this script again
    echo.
    echo You can also deploy manually without Git.
    echo.
    pause
    exit /b 0
)

echo [OK] Git is installed.
echo.

REM Check if already a git repo
if exist .git (
    echo [INFO] This is already a Git repository.
    echo.
    git remote -v 2>nul
    if %ERRORLEVEL% EQU 0 (
        echo.
        echo Your repository is connected to:
        git remote get-url origin 2>nul
        echo.
        echo You're ready to deploy!
        echo.
    ) else (
        echo [INFO] No remote repository configured.
        echo.
        echo To connect to GitHub:
        echo   1. Create a repository on GitHub
        echo   2. Run: git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git
        echo   3. Run: git push -u origin main
        echo.
    )
) else (
    echo [INFO] This is not a Git repository yet.
    echo.
    echo Would you like to initialize Git? (Y/N)
    set /p init_git="Enter Y or N: "
    if /i "!init_git!"=="Y" (
        echo.
        echo Initializing Git repository...
        git init
        git add .
        git commit -m "Initial commit - Ready for deployment"
        echo.
        echo [OK] Git repository initialized!
        echo.
        echo Next steps:
        echo   1. Create a repository on GitHub
        echo   2. Run: git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git
        echo   3. Run: git push -u origin main
        echo.
    )
)

echo ========================================
echo  Deployment Checklist
echo ========================================
echo.
echo Before deploying, make sure:
echo   [ ] Your code is in a GitHub repository (or ready to upload)
echo   [ ] Backend folder has all required files
echo   [ ] Frontend folder has all required files
echo   [ ] You have accounts on Railway and Vercel
echo.
echo ========================================
echo  Next Steps
echo ========================================
echo.
echo 1. Read: DEPLOY_PERMANENT_LINK.md for detailed instructions
echo 2. Deploy Backend to Railway: https://railway.app
echo 3. Deploy Frontend to Vercel: https://vercel.com
echo.
echo Your permanent link will be: https://your-app.vercel.app
echo.
pause

