@echo off
echo ========================================
echo  Starting Backend Server
echo ========================================
echo.

REM Get the directory where this script is located
set SCRIPT_DIR=%~dp0
set BACKEND_DIR=%SCRIPT_DIR%backend

REM Check if backend directory exists
if not exist "%BACKEND_DIR%" (
    echo [ERROR] Backend directory not found at: %BACKEND_DIR%
    echo.
    echo Please make sure you're running this script from the project root.
    echo Current directory: %CD%
    echo.
    pause
    exit /b 1
)

echo [INFO] Changing to backend directory...
cd /d "%BACKEND_DIR%"

REM Check if we're in the backend directory
if not exist "app\main.py" (
    echo [ERROR] app\main.py not found in backend directory
    echo.
    echo Current directory: %CD%
    echo.
    pause
    exit /b 1
)

echo [INFO] Checking Python installation...
python --version >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Python is not installed or not in PATH
    echo Please install Python 3.8 or higher
    pause
    exit /b 1
)

echo [OK] Python found
echo.

echo [INFO] Checking dependencies...
if not exist "requirements.txt" (
    echo [ERROR] requirements.txt not found
    pause
    exit /b 1
)

echo [INFO] Installing/updating dependencies...
python -m pip install -q -r requirements.txt
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Failed to install dependencies
    pause
    exit /b 1
)

echo [OK] Dependencies installed
echo.

echo ========================================
echo  Starting Backend Server
echo ========================================
echo.
echo Backend will be available at:
echo   - API: http://localhost:8000
echo   - API Docs: http://localhost:8000/docs
echo   - Health Check: http://localhost:8000/health
echo.
echo Press Ctrl+C to stop the server
echo.

python -m uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

pause


