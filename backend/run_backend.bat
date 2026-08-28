@echo off
REM run_backend.bat — checks Node/npm, installs deps and starts server
cd /d "C:\Users\shahz\OneDrive\Desktop\laza_app\backend"
node -v >nul 2>&1nif errorlevel 1 (
  echo Node.js not found. Please install Node.js LTS from https://nodejs.org/
  pause
  exit /b 1
)
npm -v >nul 2>&1nif errorlevel 1 (
  echo npm not found. Ensure Node.js is installed and PATH is updated.
  pause
  exit /b 1
)
echo Installing dependencies...
npm install --no-audit --no-fundnif errorlevel 1 (
  echo npm install failed. Check the output above.
  pause
  exit /b 1
)
echo Starting server on port 3000...
npm start
pause
