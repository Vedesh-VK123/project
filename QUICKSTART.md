# Quick Start Guide

## 🚀 Get Started in 5 Minutes

### 1. Backend Setup (Terminal 1)

```bash
cd backend
pip install -r requirements.txt
uvicorn app.main:app --reload
```

Backend runs at: `http://localhost:8000`
API Docs: `http://localhost:8000/docs`

### 2. Frontend Setup (Terminal 2)

```bash
cd frontend
npm install
npm start
```

Frontend runs at: `http://localhost:3000`

### 3. Create Environment Files

**Backend** (create `backend/.env`):
```
DATABASE_URL=sqlite:///./skill_gap_analysis.db
SECRET_KEY=your-secret-key-here
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=30
```

**Frontend** (create `frontend/.env`):
```
REACT_APP_API_URL=http://localhost:8000
```

### 4. Start Using the Application

1. Open `http://localhost:3000` in your browser
2. Add users in the Users page
3. Add skills in the Skills page
4. Assess user skills
5. Create roles and define required skills in Analysis page
6. Perform gap analysis!

## 📁 Project Structure

```
nnn/
├── backend/          # FastAPI backend
├── frontend/         # React frontend
├── README.md         # Full documentation
├── SETUP.md          # Detailed setup guide
└── QUICKSTART.md     # This file
```

## 🔧 Troubleshooting

- **Port already in use**: Change ports in the startup commands
- **Module not found**: Run `pip install -r requirements.txt` or `npm install`
- **CORS errors**: Make sure backend is running before frontend
- **Database errors**: The database is created automatically on first run

## 📚 Next Steps

See `README.md` for full documentation and `SETUP.md` for detailed setup instructions.

