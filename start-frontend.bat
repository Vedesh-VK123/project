@echo off
echo ========================================
echo  Starting Frontend Server
echo ========================================
echo.

REM Get the directory where this script is located
set SCRIPT_DIR=%~dp0
set FRONTEND_DIR=%SCRIPT_DIR%frontend

REM Check if frontend directory exists
if not exist "%FRONTEND_DIR%" (
    echo [ERROR] Frontend directory not found at: %FRONTEND_DIR%
    echo.
    echo Please make sure you're running this script from the project root.
    echo Current directory: %CD%
    echo.
    pause
    exit /b 1
)

echo [INFO] Changing to frontend directory...
cd /d "%FRONTEND_DIR%"

REM Check if we're in the frontend directory
if not exist "package.json" (
    echo [ERROR] package.json not found in frontend directory
    echo.
    echo Current directory: %CD%
    echo.
    pause
    exit /b 1
)

echo [INFO] Checking Node.js installation...
node --version >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Node.js is not installed or not in PATH
    echo Please install Node.js from https://nodejs.org
    pause
    exit /b 1
)

echo [OK] Node.js found
echo.

echo [INFO] Checking npm installation...
npm --version >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] npm is not installed
    pause
    exit /b 1
)

echo [OK] npm found
echo.

REM Check if node_modules exists
if not exist "node_modules" (
    echo [INFO] Installing dependencies (this may take a few minutes)...
    call npm install
    if %ERRORLEVEL% NEQ 0 (
        echo [ERROR] Failed to install dependencies
        pause
        exit /b 1
    )
    echo [OK] Dependencies installed
    echo.
) else (
    echo [INFO] Dependencies already installed
    echo.
)

REM Check for .env file
if not exist ".env" (
    echo [INFO] Creating .env file...
    (
        echo REACT_APP_API_URL=http://localhost:8000
    ) > .env
    echo [OK] .env file created with default API URL
    echo.
)

echo ========================================
echo  Starting Frontend Server
echo ========================================
echo.
echo Frontend will be available at:
echo   - Application: http://localhost:3000
echo.
echo The browser will open automatically.
echo Press Ctrl+C to stop the server
echo.

call npm start

pause


