@echo off
echo.
echo ================================
echo   MongoDB Connection Setup
echo ================================
echo.
echo Current MongoDB URI in .env:
echo.
findstr "MONGODB_URI" .env
echo.
echo --------------------------------
echo.
echo Paste your MongoDB Atlas connection string here:
echo (Format: mongodb+srv://username:password@cluster.mongodb.net/klh-lost-found)
echo.
set /p MONGO_URI="Enter connection string: "
echo.
echo Updating .env file...
echo.

REM Backup current .env
copy .env .env.backup >nul 2>&1

REM Update MONGODB_URI
powershell -Command "(Get-Content .env) -replace 'MONGODB_URI=.*', 'MONGODB_URI=%MONGO_URI%' | Set-Content .env"

echo.
echo ✅ MongoDB URI updated in .env file!
echo.
echo New connection string:
findstr "MONGODB_URI" .env
echo.
echo --------------------------------
echo.
echo Ready to start real server!
echo.
echo Run: npm start
echo.
pause
