#!/bin/bash

echo "========================================"
echo " Starting Frontend Server"
echo "========================================"
echo ""

# Check if we're in the frontend directory
if [ ! -f "package.json" ]; then
    echo "[ERROR] Please run this script from the frontend directory"
    echo ""
    echo "Current directory: $(pwd)"
    echo ""
    exit 1
fi

echo "[INFO] Checking Node.js installation..."
if ! command -v node &> /dev/null; then
    echo "[ERROR] Node.js is not installed or not in PATH"
    echo "Please install Node.js from https://nodejs.org"
    exit 1
fi

echo "[OK] Node.js found: $(node --version)"
echo ""

echo "[INFO] Checking npm installation..."
if ! command -v npm &> /dev/null; then
    echo "[ERROR] npm is not installed"
    exit 1
fi

echo "[OK] npm found: $(npm --version)"
echo ""

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "[INFO] Installing dependencies (this may take a few minutes)..."
    npm install
    if [ $? -ne 0 ]; then
        echo "[ERROR] Failed to install dependencies"
        exit 1
    fi
    echo "[OK] Dependencies installed"
    echo ""
else
    echo "[INFO] Dependencies already installed"
    echo ""
fi

# Check for .env file
if [ ! -f ".env" ]; then
    echo "[INFO] Creating .env file..."
    echo "REACT_APP_API_URL=http://localhost:8000" > .env
    echo "[OK] .env file created with default API URL"
    echo ""
fi

echo "========================================"
echo " Starting Frontend Server"
echo "========================================"
echo ""
echo "Frontend will be available at:"
echo "  - Application: http://localhost:3000"
echo ""
echo "The browser will open automatically."
echo "Press Ctrl+C to stop the server"
echo ""

npm start

