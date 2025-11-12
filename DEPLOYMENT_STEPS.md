# 🚀 Get Your Permanent Public Link - Step by Step

## Your Goal: `https://your-app.vercel.app`

---

## 📋 Prerequisites

- [ ] GitHub account (free) - https://github.com
- [ ] Railway account (free) - https://railway.app  
- [ ] Vercel account (free) - https://vercel.com

---

## Step 1: Upload Code to GitHub (5 minutes)

### Option A: If you have Git installed

1. **Create a new repository on GitHub:**
   - Go to https://github.com/new
   - Name it: `skill-gap-analysis`
   - Make it **Public**
   - Click "Create repository"

2. **Upload your code:**
   ```powershell
   # In your project folder
   git init
   git add .
   git commit -m "Initial commit"
   git branch -M main
   git remote add origin https://github.com/YOUR_USERNAME/skill-gap-analysis.git
   git push -u origin main
   ```

### Option B: Without Git (Manual Upload)

1. Go to https://github.com/new
2. Create repository: `skill-gap-analysis` (Public)
3. Click "uploading an existing file"
4. Drag and drop all your project files
5. Click "Commit changes"

---

## Step 2: Deploy Backend to Railway (5 minutes)

1. **Go to Railway:** https://railway.app
2. **Sign up/Login** (use GitHub for easiest setup)
3. **Click "New Project"**
4. **Select "Deploy from GitHub repo"**
5. **Choose your repository**
6. **Configure:**
   - Click on the service
   - Go to **Settings** → **Root Directory**
   - Set to: `backend`
   - Click **Save**
7. **Add Environment Variable:**
   - Go to **Variables** tab
   - Click **"New Variable"**
   - **Name:** `ALLOWED_ORIGINS`
   - **Value:** `https://your-app.vercel.app` (placeholder - update after frontend)
   - Click **Add**
8. **Wait for deployment** (2-3 minutes)
9. **Get your backend URL:**
   - Click on service → **Settings**
   - Copy the **Public Domain** URL
   - Example: `https://skill-gap-backend.railway.app`
   - **SAVE THIS URL!**

10. **Test backend:**
    - Visit: `https://your-backend.railway.app/health`
    - Should see: `{"status":"healthy"}`

---

## Step 3: Deploy Frontend to Vercel (5 minutes)

1. **Go to Vercel:** https://vercel.com
2. **Sign up/Login** (use GitHub for easiest setup)
3. **Click "Add New..." → "Project"**
4. **Click "Import Git Repository"**
5. **Select your repository**
6. **Configure Project:**
   - **Framework Preset:** Create React App (auto-detected)
   - Click **"Root Directory"** → **"Edit"**
   - Set to: `frontend`
   - Click **Continue**
7. **Add Environment Variable:**
   - Scroll to **"Environment Variables"**
   - Click **"Add"**
   - **Key:** `REACT_APP_API_URL`
   - **Value:** Your Railway backend URL (from Step 2)
     - Example: `https://skill-gap-backend.railway.app`
   - Click **Add**
8. **Click "Deploy"**
9. **Wait for build** (2-3 minutes)
10. **Get your public link:**
    - Once deployed, you'll see: "Congratulations! Your project has been deployed"
    - Your URL will be: `https://your-app.vercel.app`
    - **THIS IS YOUR PERMANENT PUBLIC LINK! 🎉**

---

## Step 4: Update Backend CORS (2 minutes)

1. **Go back to Railway dashboard**
2. **Select your backend service**
3. **Go to Variables tab**
4. **Find `ALLOWED_ORIGINS`**
5. **Click "Edit"**
6. **Update value to your Vercel URL:**
   - Example: `https://skill-gap-analysis.vercel.app`
7. **Save** - Railway will auto-redeploy

---

## ✅ Done!

**Your permanent public link:**
```
https://your-app.vercel.app
```

**Share this link with anyone!**

---

## 🔍 Verify Everything Works

1. Visit your Vercel URL
2. The app should load
3. Try adding a user
4. Check if data saves (backend connection working)

---

## 🆘 Troubleshooting

### CORS Errors
- Make sure `ALLOWED_ORIGINS` in Railway matches your exact Vercel URL
- No trailing slash!

### Frontend Can't Connect
- Verify `REACT_APP_API_URL` in Vercel = your Railway backend URL
- Test backend: `https://your-backend.railway.app/health`

### Build Failures
- Check build logs in Vercel/Railway dashboards
- Make sure all files are uploaded to GitHub

---

## 📞 Quick Links

- **Railway Dashboard:** https://railway.app/dashboard
- **Vercel Dashboard:** https://vercel.com/dashboard
- **GitHub:** https://github.com

---

**Need more details?** See `DEPLOY_PERMANENT_LINK.md` for comprehensive guide.

