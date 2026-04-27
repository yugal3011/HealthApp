@echo off
echo Starting SmartBite Application...
echo.

echo Step 1: Installing dependencies...
call npm install
if %ERRORLEVEL% neq 0 (
    echo.
    echo ERROR: Failed to install dependencies. Please check the error above.
    pause
    exit /b %ERRORLEVEL%
)

echo.
echo Step 2: Generating Prisma Client and Database...
call npx prisma db push
if %ERRORLEVEL% neq 0 (
    echo.
    echo ERROR: Failed to create database. Please check the error above.
    pause
    exit /b %ERRORLEVEL%
)

echo.
echo Step 3: Starting Next.js Dev Server...
call npm run dev
if %ERRORLEVEL% neq 0 (
    echo.
    echo ERROR: Next.js dev server crashed. Please check the error above.
    pause
    exit /b %ERRORLEVEL%
)

pause
