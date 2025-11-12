@echo off
echo ========================================
echo  Cloud Deployment Helper
echo ========================================
echo.

echo This script will help you deploy to cloud platforms.
echo.
echo Choose your deployment method:
echo.
echo 1. Deploy to Vercel + Railway (Recommended - Free, Permanent)
echo 2. Quick ngrok tunnel (Temporary, for testing)
echo 3. Show deployment instructions
echo.
set /p choice="Enter your choice (1-3): "

if "%choice%"=="1" goto vercel_railway
if "%choice%"=="2" goto ngrok
if "%choice%"=="3" goto instructions
goto end

:vercel_railway
echo.
echo ========================================
echo  Vercel + Railway Deployment
echo ========================================
echo.
echo Step 1: Deploy Backend to Railway
echo   1. Go to https://railway.app
echo   2. New Project ^> Deploy from GitHub
echo   3. Select your repo, set root directory to: backend
echo   4. Add environment variable: ALLOWED_ORIGINS (update after frontend)
echo   5. Copy your Railway backend URL
echo.
echo Step 2: Deploy Frontend to Vercel
echo   1. Go to https://vercel.com
echo   2. Import Git Repository
echo   3. Set root directory to: frontend
echo   4. Add environment variable: REACT_APP_API_URL = your Railway URL
echo   5. Deploy!
echo.
echo Step 3: Update Backend CORS
echo   - Go back to Railway
echo   - Update ALLOWED_ORIGINS to your Vercel URL
echo.
echo Your public link will be: https://your-app.vercel.app
echo.
echo See GET_PUBLIC_LINK.md for detailed instructions.
goto end

:ngrok
echo.
echo ========================================
echo  ngrok Quick Tunnel
echo ========================================
echo.
echo First, make sure your app is running:
echo   - Backend: http://localhost:8000
echo   - Frontend: http://localhost:3000
echo.
where ngrok >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ngrok is not installed.
    echo.
    echo Install ngrok:
    echo   1. Download from https://ngrok.com/download
    echo   2. Or run: choco install ngrok
    echo.
    echo Then run this script again.
    goto end
)

echo Starting ngrok tunnel for frontend (port 3000)...
echo.
echo Your public URL will be shown below.
echo Press Ctrl+C to stop the tunnel.
echo.
ngrok http 3000
goto end

:instructions
echo.
echo Opening deployment instructions...
start GET_PUBLIC_LINK.md
goto end

:end
echo.
pause

