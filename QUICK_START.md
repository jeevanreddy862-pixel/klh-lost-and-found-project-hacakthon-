# ⚡ FASTEST WAY TO GET STARTED - MongoDB Atlas (Cloud)

## No Installation Needed! Use Cloud MongoDB (2 minutes)

### Step 1: Create Free MongoDB Atlas Account
1. Go to: https://www.mongodb.com/cloud/atlas/register
2. Sign up with Google/Email (free forever)

### Step 2: Create Free Cluster (Click-Click-Done)
1. After login, click "Build a Database"
2. Choose "FREE" tier (M0)
3. Select any cloud provider (AWS/Google/Azure)
4. Click "Create Cluster" (takes ~3 minutes to provision)

### Step 3: Setup Access
1. **Create Database User:**
   - Click "Database Access" (left menu)
   - Click "Add New Database User"
   - Username: `klhuser`
   - Password: `klhpass123` (or your choice)
   - Click "Add User"

2. **Allow Your IP:**
   - Click "Network Access" (left menu)
   - Click "Add IP Address"
   - Click "Allow Access from Anywhere" (for development)
   - Click "Confirm"

### Step 4: Get Connection String
1. Click "Database" (left menu)
2. Click "Connect" on your cluster
3. Choose "Connect your application"
4. Copy the connection string (looks like):
   ```
   mongodb+srv://klhuser:<password>@cluster0.xxxxx.mongodb.net/?retryWrites=true&w=majority
   ```

### Step 5: Update Your .env File
1. Open `.env` in project root
2. Replace the MongoDB URI:
   ```
   MONGODB_URI=mongodb+srv://klhuser:klhpass123@cluster0.xxxxx.mongodb.net/klh-lost-found?retryWrites=true&w=majority
   ```
   (Replace `<password>` with your actual password and update the cluster URL)

### Step 6: Start Website!
```bash
npm start
```

Done! Your website will now use cloud MongoDB. ✅

---

## Alternative: Install MongoDB Locally (Slower)

If you prefer local installation:

### Option 1: Direct Download
1. Download: https://www.mongodb.com/try/download/community
2. Run installer (use default settings)
3. Start MongoDB:
   ```bash
   mongod
   ```

### Option 2: Wait for winget (Currently Installing)
The winget install is running in the background. If it completes, run:
```bash
mongod
```

---

## Which Should You Choose?

**MongoDB Atlas (Cloud)** ⚡ RECOMMENDED
- ✅ NO installation needed
- ✅ Works immediately
- ✅ Free forever
- ✅ Reliable and fast
- ✅ Accessible from anywhere
- ⏱️ Setup time: 2-3 minutes

**Local MongoDB**
- ❌ Requires installation
- ❌ Need to start manually each time
- ❌ Uses disk space
- ✅ Works offline
- ⏱️ Setup time: 10-15 minutes

---

## 🚀 Quick Start Command (After MongoDB is Ready)

```bash
npm start
```

Then open: http://localhost:3000
