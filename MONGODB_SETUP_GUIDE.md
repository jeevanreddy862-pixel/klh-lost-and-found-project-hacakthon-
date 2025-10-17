# 🚀 Setting Up Real MongoDB Database (5 Minutes)

## Follow These Steps:

### Step 1: Create MongoDB Atlas Account (Free)

1. **Go to:** https://www.mongodb.com/cloud/atlas/register

2. **Sign up** with:
   - Google account (fastest), OR
   - Email + password

3. **Click "Sign Up"**

---

### Step 2: Create Free Cluster

1. After login, click **"Build a Database"**

2. Choose **"M0 FREE"** tier:
   - Click the **FREE** option (says "Shared" with $0/month)

3. **Cloud Provider:** Pick any (AWS/Google/Azure - doesn't matter)

4. **Region:** Pick closest to you or leave default

5. Click **"Create"** (takes 1-3 minutes to provision)

---

### Step 3: Create Database User

1. You'll see a popup "Security Quickstart"

2. **Username:** `klhuser`

3. **Password:** `klhpass123` (or choose your own - REMEMBER IT!)

4. Click **"Create User"**

---

### Step 4: Allow Network Access

1. Same popup, scroll down to "Where would you like to connect from?"

2. Click **"Add My Current IP Address"**

3. **ALSO** click **"Add a Different IP Address"**
   - Enter: `0.0.0.0/0`
   - Description: "Allow all"
   - Click **"Add Entry"**

4. Click **"Finish and Close"**

---

### Step 5: Get Connection String

1. Click **"Connect"** button on your cluster

2. Choose **"Connect your application"**

3. **Driver:** Node.js
   **Version:** 4.1 or later (default)

4. **Copy the connection string** - it looks like:
   ```
   mongodb+srv://klhuser:<password>@cluster0.xxxxx.mongodb.net/?retryWrites=true&w=majority
   ```

5. **IMPORTANT:** Replace `<password>` with your actual password (`klhpass123`)

6. **Add database name:** Add `/klh-lost-found` before the `?`

   **Final string should look like:**
   ```
   mongodb+srv://klhuser:klhpass123@cluster0.xxxxx.mongodb.net/klh-lost-found?retryWrites=true&w=majority
   ```

---

### Step 6: Update .env File

1. **Open file:** `.env` in your project root

2. **Replace the MongoDB URI line** with your connection string:
   ```
   MONGODB_URI=mongodb+srv://klhuser:klhpass123@cluster0.xxxxx.mongodb.net/klh-lost-found?retryWrites=true&w=majority
   ```

3. **Save the file**

---

### Step 7: Start Real Server

1. **Close the demo server windows** (if any are open)

2. **Run command:**
   ```bash
   npm start
   ```

3. **Two windows will open:**
   - Server (Backend with real database)
   - Client (Frontend)

4. **Browser opens:** http://localhost:3000

---

## ✅ You're Done!

**Now you have:**
- ✅ Real MongoDB database (512MB free storage)
- ✅ Data saved permanently
- ✅ Items persist after restart
- ✅ Multiple users can register
- ✅ Full functionality

---

## Quick Reference:

**MongoDB Atlas Dashboard:** https://cloud.mongodb.com

**Your Connection String Format:**
```
mongodb+srv://USERNAME:PASSWORD@cluster0.xxxxx.mongodb.net/klh-lost-found?retryWrites=true&w=majority
```

**Start Command:**
```bash
npm start
```

**Check Database:**
- Go to MongoDB Atlas dashboard
- Click "Browse Collections"
- See your data: users, items, claims

---

## Need Help?

If you get stuck, tell me at which step and I'll help you!
