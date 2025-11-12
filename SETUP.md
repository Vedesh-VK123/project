# Quick Setup Guide

## Prerequisites
- Python 3.8+ installed
- Node.js 14+ and npm installed

## Step 1: Backend Setup

1. Navigate to backend directory:
```bash
cd backend
```

2. Create virtual environment (optional but recommended):
```bash
# Windows
python -m venv venv
venv\Scripts\activate

# macOS/Linux
python3 -m venv venv
source venv/bin/activate
```

3. Install Python dependencies:
```bash
pip install -r requirements.txt
```

4. Create `.env` file:
```bash
# Windows
copy .env.example .env

# macOS/Linux
cp .env.example .env
```

5. Start the backend server:
```bash
# Using the startup script (Windows)
start.bat

# Using the startup script (macOS/Linux)
chmod +x start.sh
./start.sh

# Or manually
uvicorn app.main:app --reload
```

The backend API will be running at `http://localhost:8000`
API documentation: `http://localhost:8000/docs`

## Step 2: Frontend Setup

1. Open a new terminal and navigate to frontend directory:
```bash
cd frontend
```

2. Create `.env` file:
```bash
# Windows
echo REACT_APP_API_URL=http://localhost:8000 > .env

# macOS/Linux
echo "REACT_APP_API_URL=http://localhost:8000" > .env
```

3. Install dependencies:
```bash
npm install
```

4. Start the frontend development server:
```bash
# Using the startup script (Windows)
start.bat

# Using the startup script (macOS/Linux)
chmod +x start.sh
./start.sh

# Or manually
npm start
```

The frontend will be running at `http://localhost:3000`

## Step 3: Using the Application

1. **Add Users**: Go to Users page and add employees
2. **Add Skills**: Go to Skills page and create skills
3. **Assess Skills**: Add skill assessments for users
4. **Create Roles**: Go to Analysis page and create roles with required skills
5. **Perform Analysis**: Select a user and role to see the gap analysis

## Troubleshooting

### Backend Issues
- Make sure port 8000 is not in use
- Check that all dependencies are installed: `pip install -r requirements.txt`
- Verify the database file is created (should be automatic)

### Frontend Issues
- Make sure port 3000 is not in use
- Check that node_modules is installed: `npm install`
- Verify the `.env` file has the correct API URL
- Make sure the backend is running before starting the frontend

### CORS Issues
- Make sure the backend CORS settings allow `http://localhost:3000`
- Check that both servers are running

## Database

The application uses SQLite by default. The database file `skill_gap_analysis.db` will be created automatically in the backend directory when you first run the application.

## API Documentation

Once the backend is running, visit `http://localhost:8000/docs` for interactive API documentation where you can test all endpoints.

