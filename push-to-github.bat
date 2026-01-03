@echo off
setlocal

echo Checking for git...
git --version >nul 2>&1
if errorlevel 1 (
  echo Git not found. Install Git (https://git-scm.com/) and re-run this script.
  pause
  exit /b 1
)

set /p REMOTE_URL=Remote repo URL: 
if "%REMOTE_URL%"=="" (
  echo No URL provided, aborting.
  pause
  exit /b 1
)

echo Initializing git repository (if not already)...
git init
git rev-parse --is-inside-work-tree >nul 2>&1 || ()  exit /b 1

git add .
git commit -m "chore: initial project commit" 2>nul || echo Nothing to commit or commit failed.
git branch -M main 2>nul
git remote remove origin 2>nul || echo
git remote add origin %REMOTE_URL%
echo Pushing to %REMOTE_URL% ...
git push -u origin main
if errorlevel 1 (
    echo Push failed. If this is the first push, make sure you have permissions and authenticated (GitHub PAT or gh auth).
) else (
    echo Push succeeded.
)
pause


















endlocalpause)
necho Done.  echo Push succeeded.) else (  echo Push failed. If this is the first push, make sure you have permissions and authenticated (GitHub PAT or gh auth). )
ngit add .
ngit commit -m "chore: initial project commit" 2>nul || echo Nothing to commit or commit failed.
ngit branch -M main 2>nul
ngit remote remove origin 2>nul || echo
ngit remote add origin %REMOTE_URL%
necho Pushing to %REMOTE_URL% ...
ngit push -u origin main
nif errorlevel 1 (  git init
necho Initializing git repository (if not already)...
ngit rev-parse --is-inside-work-tree >nul 2>&1 || ()  exit /b 1  pause  echo No URL provided, aborting.set /p REMOTE_URL=Remote repo URL: 
nif "%REMOTE_URL%"=="" (
necho Enter the remote repository URL (HTTPS), for example:
necho https://github.com/youruser/yourrepo.git
necho.)  exit /b 1  pause  echo Git not found. Install Git (https://git-scm.com/) and re-run this script.
necho Checking for git...
ngit --version >nul 2>&1
nif errorlevel 1 (:: Usage: double-click or run from project folder; supply repo URL when prompted.:: Simple helper to initialize git repo and push to GitHub