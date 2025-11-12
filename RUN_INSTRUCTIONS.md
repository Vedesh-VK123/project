# Running the Skill Gap Analysis Project

## ✅ Backend Status: RUNNING

The backend server is currently running at: **http://localhost:8000**

- Health Check: http://localhost:8000/health
- API Documentation: http://localhost:8000/docs
- API Root: http://localhost:8000/

## ⚠️ Frontend Setup Required

Node.js and npm are required to run the frontend. Please install them if you haven't already.

### Install Node.js

1. Download Node.js from: https://nodejs.org/
2. Install the LTS version (recommended)
3. Restart your terminal after installation
4. Verify installation:
   ```bash
   node --version
   npm --version
   ```

### Start the Frontend

Once Node.js is installed:

1. Open a new terminal
2. Navigate to the frontend directory:
   ```bash
   cd frontend
   ```
3. Install dependencies:
   ```bash
   npm install
   ```
4. Start the development server:
   ```bash
   npm start
   ```
5. The frontend will open at: **http://localhost:3000**

## 🚀 Quick Start Commands

### Backend (Already Running)
```bash
cd backend
python -m uvicorn app.main:app --reload --port 8000
```

### Frontend (After Node.js Installation)
```bash
cd frontend
npm install
npm start
```

## 📝 Notes

- The backend uses SQLite database (created automatically)
- Backend runs on port 8000
- Frontend runs on port 3000
- CORS is configured to allow frontend-backend communication
- Environment variables are set with defaults (no .env file needed for basic setup)

## 🔍 Verify Backend is Running

You can test the backend API at:
- http://localhost:8000/docs (Interactive API documentation)
- http://localhost:8000/health (Health check endpoint)

## 🛠️ Troubleshooting

### Backend Issues
- Make sure port 8000 is not used by another application
- Check that all Python dependencies are installed: `pip install -r requirements.txt`
- Verify the database file is created (backend/skill_gap_analysis.db)

### Frontend Issues
- Make sure Node.js is installed and in PATH
- Check that port 3000 is not used by another application
- Verify the backend is running before starting the frontend
- Check that REACT_APP_API_URL is set to http://localhost:8000

## 📚 Next Steps

1. Install Node.js if not already installed
2. Start the frontend server
3. Open http://localhost:3000 in your browser
4. Start using the Skill Gap Analysis application!

