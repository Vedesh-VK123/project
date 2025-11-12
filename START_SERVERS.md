# Running Frontend and Backend as Independent Servers

This guide shows you how to run the frontend and backend servers independently on localhost.

---

## 🚀 Quick Start

### Option 1: Using Batch Scripts (Windows)

**Start Backend:**
```powershell
cd backend
.\start-server.bat
```

**Start Frontend (in a new terminal):**
```powershell
cd frontend
.\start-server.bat
```

### Option 2: Using Shell Scripts (Mac/Linux)

**Start Backend:**
```bash
cd backend
chmod +x start-server.sh
./start-server.sh
```

**Start Frontend (in a new terminal):**
```bash
cd frontend
chmod +x start-server.sh
./start-server.sh
```

### Option 3: Manual Commands

**Start Backend:**
```powershell
# Windows PowerShell
cd backend
python -m pip install -r requirements.txt
python -m uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

```bash
# Mac/Linux
cd backend
pip install -r requirements.txt
python -m uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

**Start Frontend:**
```powershell
# Windows PowerShell
cd frontend
npm install
npm start
```

```bash
# Mac/Linux
cd frontend
npm install
npm start
```

---

## 📍 Server URLs

Once both servers are running:

- **Frontend:** http://localhost:3000
- **Backend API:** http://localhost:8000
- **API Documentation:** http://localhost:8000/docs
- **Health Check:** http://localhost:8000/health

---

## 🔧 Configuration

### Backend Configuration

The backend server:
- Runs on port **8000**
- Auto-reloads on code changes (development mode)
- Creates database automatically on first run
- CORS is configured to allow `http://localhost:3000`

### Frontend Configuration

The frontend server:
- Runs on port **3000**
- Auto-opens browser on start
- Connects to backend at `http://localhost:8000`
- Hot-reloads on code changes

**Environment Variables:**
- Create `frontend/.env` file with:
  ```
  REACT_APP_API_URL=http://localhost:8000
  ```
- The start script creates this automatically if it doesn't exist

---

## 📝 Step-by-Step Instructions

### 1. Start Backend Server

**Terminal 1:**
```powershell
# Navigate to backend directory
cd C:\Users\Vedesh\OneDrive\Desktop\nnn\backend

# Run the start script
.\start-server.bat
```

You should see:
```
INFO:     Uvicorn running on http://0.0.0.0:8000
INFO:     Application startup complete.
```

### 2. Start Frontend Server

**Terminal 2 (new terminal window):**
```powershell
# Navigate to frontend directory
cd C:\Users\Vedesh\OneDrive\Desktop\nnn\frontend

# Run the start script
.\start-server.bat
```

You should see:
```
Compiled successfully!
You can now view skill-gap-analysis-frontend in the browser.
  Local:            http://localhost:3000
```

The browser should open automatically to http://localhost:3000

---

## ✅ Verify Everything is Working

1. **Check Backend:**
   - Open: http://localhost:8000/health
   - Should see: `{"status":"healthy"}`

2. **Check Frontend:**
   - Open: http://localhost:3000
   - Should see the application interface

3. **Check API Docs:**
   - Open: http://localhost:8000/docs
   - Should see interactive API documentation

---

## 🛑 Stopping the Servers

- **Backend:** Press `Ctrl+C` in the backend terminal
- **Frontend:** Press `Ctrl+C` in the frontend terminal

---

## 🔄 Running in Background (Optional)

### Windows PowerShell

**Backend:**
```powershell
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd 'C:\Users\Vedesh\OneDrive\Desktop\nnn\backend'; .\start-server.bat"
```

**Frontend:**
```powershell
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd 'C:\Users\Vedesh\OneDrive\Desktop\nnn\frontend'; .\start-server.bat"
```

### Mac/Linux

**Backend:**
```bash
cd backend
./start-server.sh &
```

**Frontend:**
```bash
cd frontend
./start-server.sh &
```

---

## 🆘 Troubleshooting

### Backend Issues

**Port 8000 already in use:**
- Stop other applications using port 8000
- Or change port in `start-server.bat`: `--port 8001`

**Python not found:**
- Install Python 3.8+ from https://python.org
- Make sure Python is in PATH

**Dependencies not installing:**
- Try: `python -m pip install --upgrade pip`
- Then: `python -m pip install -r requirements.txt`

### Frontend Issues

**Port 3000 already in use:**
- Stop other applications using port 3000
- React will ask to use a different port automatically

**Node.js not found:**
- Install Node.js from https://nodejs.org
- Make sure Node.js is in PATH

**npm install fails:**
- Try: `npm cache clean --force`
- Then: `npm install`

**Can't connect to backend:**
- Make sure backend is running on port 8000
- Check `frontend/.env` has: `REACT_APP_API_URL=http://localhost:8000`
- Restart frontend after changing .env

---

## 📋 Prerequisites

- **Python 3.8+** (for backend)
- **Node.js 14+** (for frontend)
- **npm** (comes with Node.js)

---

## 💡 Tips

1. **Keep both terminals open** - You need both servers running
2. **Backend must start first** - Frontend needs backend to be available
3. **Check terminal output** - Errors will be shown in the terminal
4. **Use separate terminals** - Don't run both in the same terminal window

---

## 🎯 Quick Reference

| Server | Port | URL | Script |
|--------|------|-----|--------|
| Backend | 8000 | http://localhost:8000 | `backend/start-server.bat` |
| Frontend | 3000 | http://localhost:3000 | `frontend/start-server.bat` |

---

**Ready to start?** Open two terminal windows and run the start scripts!

