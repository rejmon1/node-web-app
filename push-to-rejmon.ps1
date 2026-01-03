# PowerShell script to init git repo (if needed) and push to specified GitHub repo
$remoteUrl = 'https://github.com/rejmon1/NODE_WEB_APP.git'

# Check git
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  Write-Host 'Git not found. Install Git from https://git-scm.com/ and re-run this script.' -ForegroundColor Red
  exit 1
}

# Init repo if not inside
$inside = & git rev-parse --is-inside-work-tree 2>$null
if ($LASTEXITCODE -ne 0) {
  git init
}

git add .

# Commit (ignore if nothing to commit)
git commit -m "chore: initial project commit" 2>$null

# Ensure main branch
git branch -M main 2>$null

# Set remote
git remote remove origin 2>$null
git remote add origin $remoteUrl

# Push
Write-Host "Pushing to $remoteUrl ..."
$push = git push -u origin main
if ($LASTEXITCODE -ne 0) {
  Write-Host 'Push failed. Authenticate with GitHub (use gh auth login or provide PAT when prompted).' -ForegroundColor Yellow
} else {
  Write-Host 'Push succeeded.' -ForegroundColor Green
  Write-Host "Repo: $remoteUrl"
}

Read-Host -Prompt 'Press Enter to exit'
