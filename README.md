# KLH Lost & Found - Full Stack Application

A complete Lost & Found management system for KLH students with authentication, item posting, claiming, and real-time search.

## 🚀 Quick Start

### Prerequisites
- Node.js (v14 or higher)
- MongoDB (running locally or cloud URI)

### Installation & Running

1. **Start everything with one command:**
   ```bash
   npm start
   ```
   This will open two windows:
   - Server (backend on port 5000)
   - Client (frontend on port 3000)

2. **Manual start (alternative):**
   ```bash
   # Terminal 1 - Start backend
   npm run dev

   # Terminal 2 - Start frontend
   cd client
   npm start
   ```

### First Time Setup

1. **MongoDB Setup:**
   - Install MongoDB locally OR use MongoDB Atlas (cloud)
   - Update `.env` file with your MongoDB URI:
     ```
     MONGODB_URI=mongodb://localhost:27017/klh-lost-found
     ```

2. **Install dependencies (already done):**
   ```bash
   npm install
   cd client && npm install
   ```

3. **Access the application:**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:5000

## 📋 Features

- ✅ User Authentication (Register/Login with @klh.edu.in emails)
- ✅ Post Lost/Found Items with images
- ✅ Search & Filter items (by category, status, location)
- ✅ Claim items with messages
- ✅ User profiles with contact info
- ✅ View your posts and received claims
- ✅ Session-based authentication
- ✅ Image upload support (base64 storage)

## 🔧 API Endpoints

### Authentication
- `POST /auth/local/register` - Register new user
- `POST /auth/local/login` - Login
- `GET /auth/status` - Check auth status
- `GET /auth/logout` - Logout

### Users
- `GET /api/users/profile` - Get user profile
- `PUT /api/users/profile` - Update profile

### Items
- `GET /api/items` - Get all items (with filters)
- `GET /api/items/:id` - Get single item
- `POST /api/items` - Create item (with image upload)
- `PUT /api/items/:id` - Update item
- `DELETE /api/items/:id` - Delete item
- `POST /api/items/:id/claim` - Claim an item
- `GET /api/items/user/my-posts` - Get user's posts
- `GET /api/items/user/claims-received` - Get claims on user's posts

## 🕐 Schedule Start at Specific Time

Start the website automatically at a scheduled time:

```bash
# Start at 9:30 PM
npm run start-at -- 21:30

# Or directly
node scripts/startAt.js 21:30
```

**Notes:**
- On Windows, client opens in a new Command Prompt window
- Server runs using nodemon (auto-restart on changes)
- If time is in the past, schedules for next day

## 🗂️ Project Structure

```
dynamic-scraper/
├── server/
│   ├── models/          # MongoDB schemas (User, Item, Claim)
│   ├── routes/          # API routes (auth, users, items)
│   ├── middleware/      # Auth & file upload middleware
│   └── server.js        # Express server setup
├── client/
│   ├── src/
│   │   ├── components/  # Navbar component
│   │   ├── pages/       # All page components
│   │   ├── context/     # Auth context
│   │   └── services/    # API service
│   └── public/
├── scripts/
│   └── startAt.js       # Scheduled start script
├── .env                 # Backend environment variables
├── package.json         # Backend dependencies
└── README.md
```

## 🔐 Environment Variables

### Root `.env`
```
MONGODB_URI=mongodb://localhost:27017/klh-lost-found
PORT=5000
SESSION_SECRET=your-secret-key-here
```

### `client/.env`
```
REACT_APP_API_URL=http://localhost:5000
```

## 🛠️ Tech Stack

**Backend:**
- Express.js - Web framework
- MongoDB + Mongoose - Database
- bcryptjs - Password hashing
- express-session - Session management
- multer - File uploads
- cors - Cross-origin resource sharing

**Frontend:**
- React - UI framework
- React Router - Client-side routing
- Axios - HTTP client
- Context API - State management

## 📝 Usage

1. **Register:** Create an account with @klh.edu.in email
2. **Login:** Sign in with your credentials
3. **Post Item:** Click "Post Lost Item" and fill in details
4. **Browse:** Search for items using filters
5. **Claim:** If you find your item, click "Claim This Item"
6. **Manage:** View your posts and received claims in "My Posts"

## 🐛 Troubleshooting

**MongoDB Connection Error:**
- Ensure MongoDB is running: `mongod` or use MongoDB Atlas
- Check `.env` has correct `MONGODB_URI`

**Port Already in Use:**
- Change PORT in `.env` file
- Or kill the process using the port

**CORS Error:**
- Ensure backend is running on port 5000
- Check `client/.env` has correct API URL

## 📦 Dependencies Added

Backend packages installed:
- `bcryptjs` - Password hashing
- `express-session` - Session management
- `connect-mongo` - MongoDB session store
- `multer` - File upload handling

## 🎯 Next Steps / Enhancements

- [ ] Add Cloudinary for cloud image storage
- [ ] Email notifications for claims
- [ ] Admin dashboard
- [ ] Advanced search with AI/ML
- [ ] Mobile app (React Native)

## 📄 License

ISC

---

**Made for KLH Students** 🎓

