# Deployment Guide

This guide covers multiple deployment options for the Skill Gap Analysis Application.

## Table of Contents

1. [Docker Deployment](#docker-deployment)
2. [Railway Deployment](#railway-deployment)
3. [Render Deployment](#render-deployment)
4. [Vercel + Railway](#vercel--railway)
5. [Manual Deployment](#manual-deployment)

---

## Docker Deployment

### Prerequisites
- Docker and Docker Compose installed

### Quick Start

1. **Clone the repository** (if not already done)
```bash
git clone <your-repo-url>
cd nnn
```

2. **Update environment variables** (optional)
   - Edit `docker-compose.yml` to set `REACT_APP_API_URL` for frontend
   - Edit backend environment variables as needed

3. **Build and run**
```bash
docker-compose up -d
```

4. **Access the application**
   - Frontend: http://localhost
   - Backend API: http://localhost:8000
   - API Docs: http://localhost:8000/docs

### Individual Services

**Backend only:**
```bash
cd backend
docker build -t skill-gap-backend .
docker run -p 8000:8000 skill-gap-backend
```

**Frontend only:**
```bash
cd frontend
docker build --build-arg REACT_APP_API_URL=http://your-backend-url -t skill-gap-frontend .
docker run -p 80:80 skill-gap-frontend
```

---

## Railway Deployment

Railway is a modern platform that makes deployment easy.

### Backend Deployment

1. **Install Railway CLI** (optional)
```bash
npm i -g @railway/cli
```

2. **Login to Railway**
```bash
railway login
```

3. **Initialize Railway in backend directory**
```bash
cd backend
railway init
```

4. **Set environment variables** in Railway dashboard:
   - `DATABASE_URL` (Railway provides PostgreSQL automatically)
   - `ALLOWED_ORIGINS` (your frontend URL, e.g., `https://your-app.vercel.app`)
   - `SECRET_KEY` (generate a random secret key)

5. **Deploy**
```bash
railway up
```

### Frontend Deployment

1. **Build the frontend** with your backend URL:
```bash
cd frontend
REACT_APP_API_URL=https://your-backend.railway.app npm run build
```

2. **Deploy to Vercel/Netlify** (see below) or use Railway static hosting

---

## Render Deployment

### Backend Deployment

1. **Create a new Web Service** on Render
2. **Connect your repository**
3. **Configure:**
   - **Build Command:** `pip install -r requirements.txt`
   - **Start Command:** `uvicorn app.main:app --host 0.0.0.0 --port $PORT`
   - **Environment:** Python 3
4. **Add Environment Variables:**
   - `DATABASE_URL` (Render provides PostgreSQL)
   - `ALLOWED_ORIGINS` (your frontend URL)
   - `SECRET_KEY` (random secret key)

### Frontend Deployment

1. **Create a new Static Site** on Render
2. **Configure:**
   - **Build Command:** `npm install && npm run build`
   - **Publish Directory:** `build`
   - **Environment Variables:**
     - `REACT_APP_API_URL` (your backend URL)

---

## Vercel + Railway

### Backend (Railway)

Follow the Railway backend deployment steps above.

### Frontend (Vercel)

1. **Install Vercel CLI**
```bash
npm i -g vercel
```

2. **Navigate to frontend directory**
```bash
cd frontend
```

3. **Create `.env.production`**
```
REACT_APP_API_URL=https://your-backend.railway.app
```

4. **Deploy**
```bash
vercel --prod
```

Or use Vercel dashboard:
1. Import your repository
2. Set root directory to `frontend`
3. Add environment variable: `REACT_APP_API_URL`
4. Deploy

---

## Manual Deployment

### Backend (VPS/Server)

1. **SSH into your server**
2. **Install dependencies:**
```bash
sudo apt update
sudo apt install python3-pip python3-venv nginx
```

3. **Clone repository**
```bash
git clone <your-repo-url>
cd nnn/backend
```

4. **Create virtual environment**
```bash
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

5. **Set up systemd service** (`/etc/systemd/system/skill-gap-api.service`):
```ini
[Unit]
Description=Skill Gap Analysis API
After=network.target

[Service]
User=www-data
WorkingDirectory=/path/to/nnn/backend
Environment="PATH=/path/to/nnn/backend/venv/bin"
ExecStart=/path/to/nnn/backend/venv/bin/uvicorn app.main:app --host 0.0.0.0 --port 8000

[Install]
WantedBy=multi-user.target
```

6. **Start service**
```bash
sudo systemctl start skill-gap-api
sudo systemctl enable skill-gap-api
```

7. **Configure Nginx** (reverse proxy):
```nginx
server {
    listen 80;
    server_name api.yourdomain.com;

    location / {
        proxy_pass http://localhost:8000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

### Frontend (VPS/Server)

1. **Build the frontend**
```bash
cd frontend
npm install
REACT_APP_API_URL=https://api.yourdomain.com npm run build
```

2. **Configure Nginx**:
```nginx
server {
    listen 80;
    server_name yourdomain.com;
    root /path/to/nnn/frontend/build;

    location / {
        try_files $uri $uri/ /index.html;
    }
}
```

---

## Environment Variables

### Backend

| Variable | Description | Default |
|----------|-------------|---------|
| `DATABASE_URL` | Database connection string | `sqlite:///./skill_gap_analysis.db` |
| `ALLOWED_ORIGINS` | Comma-separated list of allowed origins | `http://localhost:3000` |
| `SECRET_KEY` | Secret key for JWT (if using auth) | - |
| `PORT` | Port to run on (for platforms like Railway) | `8000` |

### Frontend

| Variable | Description | Default |
|----------|-------------|---------|
| `REACT_APP_API_URL` | Backend API URL | `http://localhost:8000` |

---

## Database Migration

For production, consider migrating from SQLite to PostgreSQL:

1. **Install PostgreSQL adapter:**
```bash
pip install psycopg2-binary
```

2. **Update DATABASE_URL:**
```
DATABASE_URL=postgresql://user:password@host:port/database
```

3. **The application will automatically create tables on first run**

---

## SSL/HTTPS Setup

For production, always use HTTPS:

1. **Use Let's Encrypt with Certbot:**
```bash
sudo apt install certbot python3-certbot-nginx
sudo certbot --nginx -d yourdomain.com
```

2. **Or use platform-provided SSL** (Railway, Render, Vercel provide this automatically)

---

## Troubleshooting

### CORS Errors
- Ensure `ALLOWED_ORIGINS` includes your frontend URL
- Check that URLs match exactly (including protocol and port)

### Database Issues
- For SQLite: Ensure write permissions
- For PostgreSQL: Check connection string format

### Build Failures
- Check Node.js version (should be 14+)
- Check Python version (should be 3.8+)
- Clear node_modules and rebuild

---

## Production Checklist

- [ ] Set strong `SECRET_KEY`
- [ ] Use PostgreSQL instead of SQLite
- [ ] Configure proper CORS origins
- [ ] Enable HTTPS/SSL
- [ ] Set up monitoring/logging
- [ ] Configure backups
- [ ] Set up error tracking (Sentry, etc.)
- [ ] Review security headers
- [ ] Test all endpoints
- [ ] Load test the application

---

## Support

For issues or questions, please open an issue on GitHub.

