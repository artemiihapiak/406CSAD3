@echo off
setlocal

call npm ci
if errorlevel 1 exit /b 1

call npm run build
if errorlevel 1 exit /b 1

call npm test
if errorlevel 1 exit /b 1

set "OUTPUT_FILE=%TEMP%\hello-output-%RANDOM%.txt"
node build/hello.js > "%OUTPUT_FILE%"
if errorlevel 1 (
  del "%OUTPUT_FILE%"
  exit /b 1
)

node -e "const fs = require('node:fs'); if (fs.readFileSync(process.argv[1], 'utf8') !== 'Hello World\n') process.exit(1)" "%OUTPUT_FILE%"
set "CHECK_STATUS=%ERRORLEVEL%"
del "%OUTPUT_FILE%"
if not "%CHECK_STATUS%"=="0" exit /b 1
