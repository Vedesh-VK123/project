# Deploy to Get Permanent Public Link

## 🎯 Goal: Get a permanent public URL like `https://your-app.vercel.app`

---

## Step 1: Prepare Your Code (Choose One Option)

### Option A: Using GitHub (Recommended)

1. **Install Git** (if not installed):
   - Download from: https://git-scm.com/download/win
   - Install with default settings

2. **Create GitHub Repository:**
   - Go to https://github.com
   - Click "New repository"
   - Name it: `skill-gap-analysis` (or any name)
   - Make it **Public** (for free hosting)
   - Click "Create repository"

3. **Upload Your Code:**
   ```powershell
   # In your project folder (C:\Users\Vedesh\OneDrive\Desktop\nnn)
   git init
   git add .
   git commit -m "Initial commit"
   git branch -M main
   git remote add origin https://github.com/YOUR_USERNAME/skill-gap-analysis.git
   git push -u origin main
   ```
   (Replace YOUR_USERNAME with your GitHub username)

### Option B: Manual Upload (No Git Required)

You can also deploy by uploading files directly through the platforms' web interfaces.

---

## Step 2: Deploy Backend to Railway

### 2.1 Create Railway Account
1. Go to **https://railway.app**
2. Click **"Start a New Project"**
3. Sign up with GitHub (recommended) or email

### 2.2 Deploy Backend
1. Click **"New Project"**
2. Select **"Deploy from GitHub repo"** (or "Empty Project" if manual)
3. **If using GitHub:**
   - Select your repository
   - Railway will auto-detect it's a Python project
4. **Configure Settings:**
   - Click on the service
   - Go to **Settings** tab
   - Set **Root Directory** to: `backend`
5. **Add Environment Variables:**
   - Go to **Variables** tab
   - Click **"New Variable"**
   - Add these variables:
     ```
     ALLOWED_ORIGINS = https://your-app.vercel.app
     ```
     (We'll update this after frontend deployment - use a placeholder for now)
   - Railway automatically provides `DATABASE_URL` (PostgreSQL)

6. **Deploy:**
   - Railway will automatically start building and deploying
   - Wait for deployment to complete (2-3 minutes)
   - Click on the service → **Settings** → Copy the **Public Domain**
   - Your backend URL will be like: `https://your-backend.railway.app`
   - **SAVE THIS URL** - you'll need it for frontend!

### 2.3 Test Backend
- Visit: `https://your-backend.railway.app/health`
- Should see: `{"status":"healthy"}`
- Visit: `https://your-backend.railway.app/docs` for API documentation

---

## Step 3: Deploy Frontend to Vercel

### 3.1 Create Vercel Account
1. Go to **https://vercel.com**
2. Click **"Sign Up"**
3. Sign up with GitHub (recommended) or email

### 3.2 Deploy Frontend
1. Click **"Add New..."** → **"Project"**
2. Click **"Import Git Repository"**
3. **If using GitHub:**
   - Select your repository
   - Click **"Import"**
4. **Configure Project:**
   - **Framework Preset:** Create React App (auto-detected)
   - **Root Directory:** Click "Edit" and set to: `frontend`
   - **Build Command:** `npm run build` (auto-filled)
   - **Output Directory:** `build` (auto-filled)
5. **Add Environment Variable:**
   - Scroll down to **"Environment Variables"**
   - Click **"Add"**
   - **Key:** `REACT_APP_API_URL`
   - **Value:** Your Railway backend URL (from Step 2.2)
     Example: `https://your-backend.railway.app`
   - Click **"Add"**
6. **Deploy:**
   - Click **"Deploy"**
   - Wait for build to complete (2-3 minutes)
   - Once deployed, Vercel will show your deployment URL
   - Your frontend URL will be like: `https://your-app.vercel.app`
   - **SAVE THIS URL** - This is your permanent public link! 🎉

### 3.3 Test Frontend
- Visit your Vercel URL
- The app should load and connect to your backend

---

## Step 4: Update Backend CORS

1. Go back to **Railway dashboard**
2. Select your backend service
3. Go to **Variables** tab
4. Find `ALLOWED_ORIGINS` variable
5. Click **"Edit"**
6. Update the value to your Vercel frontend URL:
   ```
   https://your-app.vercel.app
   ```
7. Railway will automatically redeploy with the new setting

---

## ✅ Done! Your Permanent Public Link

**Your application is now live at:**
```
https://your-app.vercel.app
```

Share this link with anyone - it's permanent and free!

---

## 🔧 Troubleshooting

### Backend Issues

**CORS Errors:**
- Make sure `ALLOWED_ORIGINS` in Railway includes your exact Vercel URL
- No trailing slash: `https://your-app.vercel.app` (not `https://your-app.vercel.app/`)

**Database Issues:**
- Railway provides PostgreSQL automatically
- The app will create tables on first run
- If you need to populate data, you can run the populate script locally and export/import

### Frontend Issues

**Can't Connect to Backend:**
- Verify `REACT_APP_API_URL` in Vercel matches your Railway backend URL
- Check that backend is deployed and accessible
- Test backend health endpoint: `https://your-backend.railway.app/health`

**Build Failures:**
- Check Vercel build logs for errors
- Make sure all dependencies are in `package.json`
- Verify Node.js version compatibility

---

## 📝 Quick Reference

### Your URLs:
- **Frontend (Public Link):** `https://your-app.vercel.app`
- **Backend API:** `https://your-backend.railway.app`
- **API Docs:** `https://your-backend.railway.app/docs`

### Environment Variables:

**Railway (Backend):**
- `ALLOWED_ORIGINS` = `https://your-app.vercel.app`
- `DATABASE_URL` = (auto-provided)

**Vercel (Frontend):**
- `REACT_APP_API_URL` = `https://your-backend.railway.app`

---

## 🎉 Next Steps

1. Test all features on your live site
2. Share the link with others
3. (Optional) Set up a custom domain in Vercel
4. (Optional) Enable auto-deploy on git push

---

## 💡 Tips

- Both Railway and Vercel have free tiers that are perfect for this project
- Changes to your code can be automatically deployed if connected to GitHub
- Monitor your usage in both platforms' dashboards
- Set up monitoring/alerts if needed

---

**Need help?** Check the build logs in Railway and Vercel dashboards for detailed error messages.

