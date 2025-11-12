@echo off
echo ========================================
echo  Starting Both Servers
echo ========================================
echo.
echo This will start both backend and frontend servers
echo in separate windows.
echo.
echo Backend will run at: http://localhost:8000
echo Frontend will run at: http://localhost:3000
echo.
pause

REM Get the directory where this script is located
set SCRIPT_DIR=%~dp0

REM Start backend in a new window
echo Starting backend server...
start "Backend Server" cmd /k "cd /d %SCRIPT_DIR% && start-backend.bat"

REM Wait a moment for backend to start
timeout /t 3 /nobreak >nul

REM Start frontend in a new window
echo Starting frontend server...
start "Frontend Server" cmd /k "cd /d %SCRIPT_DIR% && start-frontend.bat"

echo.
echo Both servers are starting in separate windows.
echo.
echo Backend: http://localhost:8000
echo Frontend: http://localhost:3000
echo.
echo Close the windows or press Ctrl+C in each to stop the servers.
echo.
pause


