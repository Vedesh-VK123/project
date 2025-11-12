# Get a Public Link for Your Application

## 🚀 Fastest Option: Deploy to Vercel (Free & Permanent)

### Step 1: Deploy Backend to Railway (5 minutes)

1. **Go to [railway.app](https://railway.app)** and sign up/login
2. **Click "New Project"** → **"Deploy from GitHub repo"**
3. **Select your repository** and set:
   - **Root Directory:** `backend`
   - **Build Command:** (leave empty, Railway auto-detects)
   - **Start Command:** `uvicorn app.main:app --host 0.0.0.0 --port $PORT`
4. **Add Environment Variables:**
   - `ALLOWED_ORIGINS`: `https://your-app.vercel.app` (we'll update this after frontend deployment)
   - `DATABASE_URL`: (Railway provides this automatically)
5. **Deploy!** Railway will give you a URL like: `https://your-backend.railway.app`

### Step 2: Deploy Frontend to Vercel (3 minutes)

1. **Go to [vercel.com](https://vercel.com)** and sign up/login
2. **Click "Add New"** → **"Project"** → **"Import Git Repository"**
3. **Select your repository**
4. **Configure Project:**
   - **Root Directory:** `frontend`
   - **Framework Preset:** Create React App
   - **Build Command:** `npm run build`
   - **Output Directory:** `build`
5. **Add Environment Variable:**
   - **Key:** `REACT_APP_API_URL`
   - **Value:** Your Railway backend URL (from Step 1)
6. **Deploy!** Vercel will give you a URL like: `https://your-app.vercel.app`

### Step 3: Update Backend CORS

1. Go back to Railway dashboard
2. Update `ALLOWED_ORIGINS` environment variable to your Vercel URL
3. Redeploy backend (Railway auto-redeploys on env change)

### ✅ Done! Your public link is: `https://your-app.vercel.app`

---

## ⚡ Quick Temporary Option: ngrok (2 minutes)

If you just need a quick temporary link for testing:

1. **Install ngrok:**
   - Download from [ngrok.com](https://ngrok.com/download)
   - Or: `choco install ngrok` (Windows) / `brew install ngrok` (Mac)

2. **Make sure your app is running locally:**
   ```bash
   # Terminal 1: Backend
   cd backend
   python -m uvicorn app.main:app --reload --port 8000
   
   # Terminal 2: Frontend
   cd frontend
   npm start
   ```

3. **Create public tunnel for frontend:**
   ```bash
   ngrok http 3000
   ```

4. **Update backend CORS:**
   - Copy the ngrok URL (e.g., `https://abc123.ngrok.io`)
   - Update `ALLOWED_ORIGINS` in backend or set environment variable
   - Restart backend

5. **Share the ngrok URL** - it's your public link!

**Note:** ngrok free tier gives you a random URL that changes each time. For permanent link, use Vercel option above.

---

## 📋 Alternative: Render (All-in-One)

### Deploy Both on Render:

**Backend:**
1. Go to [render.com](https://render.com)
2. New → Web Service
3. Connect GitHub repo
4. Settings:
   - **Root Directory:** `backend`
   - **Build:** `pip install -r requirements.txt`
   - **Start:** `uvicorn app.main:app --host 0.0.0.0 --port $PORT`
5. Add env vars: `ALLOWED_ORIGINS` (update after frontend deploy)

**Frontend:**
1. New → Static Site
2. Connect same repo
3. Settings:
   - **Root Directory:** `frontend`
   - **Build:** `npm install && npm run build`
   - **Publish:** `build`
4. Add env var: `REACT_APP_API_URL` = your backend URL

---

## 🎯 Recommended: Vercel + Railway

- **Fastest deployment** (under 10 minutes)
- **Free tier** for both
- **Automatic HTTPS**
- **Custom domains** available
- **Auto-deploy** on git push

Your final public link will be: `https://your-app.vercel.app`

---

## Need Help?

1. Check `DEPLOYMENT.md` for detailed instructions
2. Check `QUICK_DEPLOY.md` for quick reference
3. Make sure both services are running before sharing the link

