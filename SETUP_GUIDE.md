# Setup Verification & Troubleshooting Guide

## ✅ What Was Fixed

### Backend Issues Resolved:
1. ✅ Created complete authentication system (register, login, logout)
2. ✅ Built User, Item, and Claim MongoDB models
3. ✅ Created all API endpoints the frontend needs:
   - `/auth/*` - Authentication routes
   - `/api/users/*` - User profile management
   - `/api/items/*` - Full CRUD for items with image upload
4. ✅ Added session management with MongoDB store
5. ✅ Configured CORS for frontend-backend communication
6. ✅ Added bcrypt password hashing
7. ✅ Added multer for file uploads
8. ✅ Created authentication middleware
9. ✅ Installed all missing dependencies

### Files Created:
```
server/
├── models/
│   ├── User.js          ✅ NEW
│   ├── Item.js          ✅ NEW
│   └── Claim.js         ✅ NEW
├── routes/
│   ├── auth.js          ✅ NEW
│   ├── users.js         ✅ NEW
│   └── items.js         ✅ NEW
├── middleware/
│   ├── auth.js          ✅ NEW
│   └── upload.js        ✅ NEW
└── server.js            ✅ REBUILT

client/
└── .env                 ✅ NEW
```

## 🚀 How to Run

### Option 1: One Command Start (Recommended)
```bash
npm start
```
This opens two windows:
- Server window (backend on port 5000)
- Client window (frontend on port 3000)

### Option 2: Manual Start
```bash
# Terminal 1 - Backend
npm run dev

# Terminal 2 - Frontend
cd client
npm start
```

## 📋 MongoDB Setup Required

**IMPORTANT:** You need MongoDB running to use the website!

### Option A: Local MongoDB (Recommended for Development)

1. **Install MongoDB:**
   - Download from: https://www.mongodb.com/try/download/community
   - Or use Chocolatey: `choco install mongodb`

2. **Start MongoDB:**
   ```bash
   mongod
   ```
   Keep this running in a separate terminal.

3. **Verify it's running:**
   - MongoDB should be listening on `mongodb://localhost:27017`

### Option B: MongoDB Atlas (Cloud - Free)

1. **Create free account:** https://www.mongodb.com/cloud/atlas/register

2. **Create a cluster** (free tier)

3. **Get connection string** and update `.env`:
   ```
   MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/klh-lost-found
   ```

4. **Whitelist your IP** in Atlas dashboard

## 🧪 Testing the Setup

### 1. Check Backend is Running
```bash
curl http://localhost:5000/health
```
Expected response: `{"status":"OK","message":"KLH Lost & Found API is running"}`

### 2. Check Frontend
- Open browser: http://localhost:3000
- You should see the login page

### 3. Test Registration
1. Click "Register" tab
2. Fill in:
   - Name: Test User
   - Email: test@klh.edu.in (must end with @klh.edu.in)
   - Password: test123 (min 6 characters)
3. Click "Create Account"
4. Should redirect to home page

### 4. Test Login
1. Use the same credentials
2. Should see dashboard and navbar

## ❌ Common Issues & Solutions

### Issue 1: MongoDB Connection Error
```
❌ MongoDB connection error: connect ECONNREFUSED
```
**Solution:**
- Start MongoDB: `mongod`
- Or update `.env` with MongoDB Atlas URI

### Issue 2: Port 5000 Already in Use
```
Error: listen EADDRINUSE: address already in use :::5000
```
**Solution:**
```bash
# Find and kill process
netstat -ano | findstr :5000
taskkill /PID <PID_NUMBER> /F

# Or change port in .env
PORT=5001
```

### Issue 3: CORS Error in Browser Console
```
Access to XMLHttpRequest blocked by CORS policy
```
**Solution:**
- Make sure backend is running on port 5000
- Check `client/.env` has: `REACT_APP_API_URL=http://localhost:5000`
- Restart both frontend and backend

### Issue 4: "Backend not connected" Message
**Solution:**
- Check if backend server is running
- Verify backend URL in browser: http://localhost:5000/health
- Check terminal for backend errors

### Issue 5: Can't Upload Images
**Solution:**
- Images are stored as base64 in database (works without external service)
- For production, consider adding Cloudinary integration
- Check file size < 5MB per image

### Issue 6: Session Not Persisting
**Solution:**
- Clear browser cookies
- Check MongoDB is running (sessions stored in DB)
- Try incognito/private window

## 🔍 Verify Everything Works

### Backend Health Check:
```bash
# Should return 200 OK
curl http://localhost:5000/health
```

### Auth Status Check:
```bash
# Should return {"authenticated":false} initially
curl http://localhost:5000/auth/status -H "Content-Type: application/json"
```

### Frontend Loading:
- Open http://localhost:3000
- Should see KLH Lost & Found login page
- No console errors in browser DevTools (F12)

## 📊 Database Structure

After registration, MongoDB will have:

**Database:** `klh-lost-found`

**Collections:**
- `users` - User accounts
- `items` - Lost/found items
- `claims` - Claim requests
- `sessions` - User sessions

## 🎯 Next Steps After Setup

1. ✅ Register a test account
2. ✅ Post a test item
3. ✅ Test search and filters
4. ✅ Update profile information
5. ✅ Test claiming an item
6. ✅ Check "My Posts" page

## 💡 Tips

- **Keep MongoDB running** while developing
- **Use MongoDB Compass** to view database visually
- **Check browser console** (F12) for frontend errors
- **Check terminal** for backend errors
- **Use Postman** to test API endpoints directly

## 🆘 Still Having Issues?

1. Check all terminals for error messages
2. Verify all dependencies installed: `npm list`
3. Clear browser cache and cookies
4. Restart both frontend and backend
5. Check MongoDB is running: `mongod --version`

## ✨ Features Now Working

- ✅ User registration with @klh.edu.in emails
- ✅ Secure login with password hashing
- ✅ Post lost/found items with images
- ✅ Search and filter items
- ✅ Claim items with messages
- ✅ User profile management
- ✅ View your posts and claims
- ✅ Session persistence
- ✅ Responsive UI

**All critical issues have been resolved! The website is now fully functional.** 🎉
