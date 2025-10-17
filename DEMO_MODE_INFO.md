# 🔴 IMPORTANT: You're Running DEMO MODE

## Current Status
You're running the **DEMO SERVER** which means:
- ❌ Data is NOT saved to database
- ❌ Items disappear when server restarts
- ✅ Good for testing the UI
- ✅ No MongoDB needed

## To Use REAL Database (Save Data Permanently):

### Option 1: MongoDB Atlas (Cloud - FREE, Recommended)
1. **Create account**: https://www.mongodb.com/cloud/atlas/register
2. **Create free cluster** (2 minutes)
3. **Get connection string** (looks like):
   ```
   mongodb+srv://username:password@cluster.mongodb.net/klh-lost-found
   ```
4. **Update `.env` file** with your connection string
5. **Restart with real server**:
   ```bash
   npm start
   ```
   (NOT npm run start-demo)

### Option 2: Local MongoDB
1. Install MongoDB from: https://www.mongodb.com/try/download/community
2. Start MongoDB: `mongod`
3. Restart with real server:
   ```bash
   npm start
   ```

## Commands:

**Demo Mode (Current - No Database):**
```bash
npm run start-demo
```

**Real Mode (Saves to Database):**
```bash
npm start
```

## Why Demo Mode?
- Your MongoDB isn't set up yet
- Demo mode lets you test the website immediately
- Items are stored in memory only
- Perfect for development/testing

## Next Step:
Set up MongoDB Atlas (5 minutes) to save data permanently!

---

**Current Mode:** 🟡 DEMO (Temporary Storage)
**To Enable:** 🟢 REAL (Permanent Storage) → Set up MongoDB
