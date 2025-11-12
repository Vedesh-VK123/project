# Skill Gap Analysis Application

A comprehensive web application for analyzing skill gaps between employees and their target roles. Built with Python FastAPI backend and React frontend.

## Features

- **User Management**: Add, view, and manage employees
- **Skill Management**: Create skills and assess user skill levels (1-10 scale)
- **Role Management**: Define roles and their required skill levels
- **Gap Analysis**: Perform detailed gap analysis between user skills and role requirements
- **Visualizations**: Interactive charts showing skill gaps
- **Dashboard**: Overview of users, skills, and roles

## Project Structure

```
nnn/
├── backend/                 # Python FastAPI backend
│   ├── app/
│   │   ├── __init__.py
│   │   ├── main.py         # FastAPI application
│   │   ├── database.py     # Database configuration
│   │   ├── models.py       # SQLAlchemy models
│   │   ├── schemas.py      # Pydantic schemas
│   │   └── routes/         # API routes
│   │       ├── users.py
│   │       ├── skills.py
│   │       └── analysis.py
│   ├── requirements.txt    # Python dependencies
│   └── .env.example        # Environment variables example
├── frontend/               # React frontend
│   ├── public/
│   ├── src/
│   │   ├── components/
│   │   ├── pages/          # React pages
│   │   │   ├── Dashboard.js
│   │   │   ├── Users.js
│   │   │   ├── Skills.js
│   │   │   └── Analysis.js
│   │   ├── services/       # API services
│   │   │   └── api.js
│   │   ├── App.js
│   │   └── index.js
│   ├── package.json
│   └── .env
└── README.md
```

## Setup Instructions

### Prerequisites

- Python 3.8 or higher
- Node.js 14 or higher
- npm or yarn

### Backend Setup

1. Navigate to the backend directory:
```bash
cd backend
```

2. Create a virtual environment (recommended):
```bash
python -m venv venv
```

3. Activate the virtual environment:
   - On Windows: `venv\Scripts\activate`
   - On macOS/Linux: `source venv/bin/activate`

4. Install dependencies:
```bash
pip install -r requirements.txt
```

5. Create a `.env` file from the example:
```bash
copy .env.example .env  # Windows
# or
cp .env.example .env    # macOS/Linux
```

6. Run the backend server:
```bash
uvicorn app.main:app --reload
```

The API will be available at `http://localhost:8000`
API documentation will be available at `http://localhost:8000/docs`

### Frontend Setup

1. Navigate to the frontend directory:
```bash
cd frontend
```

2. Install dependencies:
```bash
npm install
```

3. Create a `.env` file:
```bash
REACT_APP_API_URL=http://localhost:8000
```

4. Start the development server:
```bash
npm start
```

The frontend will be available at `http://localhost:3000`

## Usage

### 1. Add Users
- Navigate to the "Users" page
- Click "Add User"
- Fill in user details (name, email, role)
- Click "Create User"

### 2. Add Skills
- Navigate to the "Skills" page
- Click "Add Skill"
- Enter skill name, category, and description
- Click "Create Skill"

### 3. Assess User Skills
- Navigate to the "Skills" page
- Click "Add Assessment"
- Select a user, skill, and current level (1-10)
- Add optional notes
- Click "Create Assessment"

### 4. Create Roles and Define Required Skills
- Navigate to the "Analysis" page
- Click "Add Role"
- Enter role name and description
- Select the role and click "Add Required Skill"
- Select a skill and set the required level (1-10)

### 5. Perform Gap Analysis
- Navigate to the "Analysis" page
- Select a user and role
- Click "Analyze"
- View the gap analysis results with charts and detailed breakdown

## API Endpoints

### Users
- `GET /users` - Get all users
- `POST /users` - Create a new user
- `GET /users/{user_id}` - Get a specific user
- `DELETE /users/{user_id}` - Delete a user

### Skills
- `GET /skills` - Get all skills
- `POST /skills` - Create a new skill
- `GET /skills/{skill_id}` - Get a specific skill
- `POST /skills/assessments?user_id={user_id}` - Create/update skill assessment
- `GET /skills/assessments/{user_id}` - Get user assessments

### Analysis
- `GET /analysis/roles` - Get all roles
- `POST /analysis/roles` - Create a new role
- `GET /analysis/roles/{role_id}` - Get a specific role
- `POST /analysis/roles/{role_id}/skills` - Add required skill to role
- `GET /analysis/gap/{user_id}/{role_id}` - Perform gap analysis
- `DELETE /analysis/roles/{role_id}` - Delete a role

## Database

The application uses SQLite by default (configured in `.env`). The database file (`skill_gap_analysis.db`) will be created automatically when you first run the backend.

## Technologies Used

### Backend
- FastAPI - Modern Python web framework
- SQLAlchemy - SQL toolkit and ORM
- Pydantic - Data validation
- Uvicorn - ASGI server

### Frontend
- React - JavaScript library for building UIs
- React Router - Routing for React
- Axios - HTTP client
- Recharts - Chart library for React

## License

This project is open source and available under the MIT License.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

