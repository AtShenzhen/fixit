@echo off
setlocal
REM ============================================================
REM  Local automation: commit docs source and push to GitHub.
REM  GitHub Actions then builds and deploys to GitHub Pages.
REM  Usage: deploy.cmd [commit message]
REM  (message optional; defaults to "deploy: update docs")
REM ============================================================

cd /d "%~dp0"

if not exist ".git" (
  echo [ERROR] Not a git repository. Run this from the site root.
  exit /b 1
)

git remote get-url origin >nul 2>&1
if errorlevel 1 (
  echo [ERROR] No remote 'origin' configured.
  echo   Create a GitHub repo first, then run:
  echo     git remote add origin https://github.com/USER/REPO.git
  exit /b 1
)

set "MSG=%~1"
if "%MSG%"=="" set "MSG=deploy: update docs"

echo.
echo [1/3] Staging changes...
git add -A
if errorlevel 1 goto :fail

echo [2/3] Committing...
git commit -m "%MSG%"
if errorlevel 1 echo   Nothing to commit, or commit failed.

echo [3/3] Pushing to origin/main...
git push origin main
if errorlevel 1 goto :fail

echo.
echo [OK] Push succeeded. GitHub Actions will build and deploy shortly.
echo      Check the Actions tab for status and the live site URL.
exit /b 0

:fail
echo.
echo [FAIL] Deploy stopped. See messages above.
exit /b 1
