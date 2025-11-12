# Quick Deployment Guide

## 🚀 Fastest Way: Docker Compose

### Prerequisites
- Docker Desktop installed and running

### Deploy in 3 Steps

1. **Open terminal in project root**

2. **Run deployment script:**
   - **Windows:** Double-click `deploy.bat` or run in PowerShell:
     ```powershell
     .\deploy.bat
     ```
   - **Mac/Linux:** Run:
     ```bash
     chmod +x deploy.sh
     ./deploy.sh
     ```

3. **Or manually:**
   ```bash
   docker-compose up -d
   ```

### Access Your Application

- **Frontend:** http://localhost:3000
- **Backend API:** http://localhost:8000
- **API Documentation:** http://localhost:8000/docs

### Useful Commands

```bash
# View logs
docker-compose logs -f

# Stop services
docker-compose down

# Rebuild and restart
docker-compose up -d --build

# View running containers
docker-compose ps
```

---

## 🌐 Cloud Deployment Options

### Option 1: Railway (Recommended - Easiest)

**Backend:**
1. Go to [railway.app](https://railway.app)
2. New Project → Deploy from GitHub
3. Select your repo, set root directory to `backend`
4. Add environment variables:
   - `ALLOWED_ORIGINS`: Your frontend URL
   - `DATABASE_URL`: (Auto-provided by Railway)

**Frontend:**
1. Build with backend URL: `REACT_APP_API_URL=https://your-backend.railway.app npm run build`
2. Deploy to Vercel/Netlify (see below)

### Option 2: Vercel (Frontend) + Railway (Backend)

**Backend on Railway:**
- Follow Railway steps above

**Frontend on Vercel:**
1. Go to [vercel.com](https://vercel.com)
2. Import your repository
3. Set root directory to `frontend`
4. Add environment variable: `REACT_APP_API_URL` = your Railway backend URL
5. Deploy!

### Option 3: Render

**Backend:**
1. Go to [render.com](https://render.com)
2. New Web Service
3. Connect GitHub repo
4. Settings:
   - Build: `pip install -r requirements.txt`
   - Start: `uvicorn app.main:app --host 0.0.0.0 --port $PORT`
   - Environment: Python 3

**Frontend:**
1. New Static Site
2. Build: `npm install && npm run build`
3. Publish: `build`
4. Environment: `REACT_APP_API_URL` = your backend URL

---

## 📝 Environment Variables

### Backend (.env or platform settings)
```
DATABASE_URL=sqlite:///./skill_gap_analysis.db
ALLOWED_ORIGINS=http://localhost:3000,https://your-frontend.vercel.app
SECRET_KEY=your-random-secret-key
```

### Frontend (.env or platform settings)
```
REACT_APP_API_URL=https://your-backend.railway.app
```

---

## ✅ Post-Deployment Checklist

- [ ] Test frontend loads correctly
- [ ] Test API endpoints work
- [ ] Verify CORS is configured correctly
- [ ] Check database is accessible
- [ ] Test all major features
- [ ] Set up monitoring (optional)

---

## 🆘 Troubleshooting

**CORS Errors?**
- Make sure `ALLOWED_ORIGINS` includes your frontend URL exactly
- Check for trailing slashes

**Can't connect to backend?**
- Verify backend URL in frontend environment variables
- Check backend is running and accessible

**Database issues?**
- For production, use PostgreSQL instead of SQLite
- Check connection string format

---

For detailed deployment instructions, see [DEPLOYMENT.md](./DEPLOYMENT.md)

