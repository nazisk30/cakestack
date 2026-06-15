# ═══════════════════════════════════════════════════════
#  CakeStack.in — One-command Netlify deploy (Windows)
#  Right-click this file → "Run with PowerShell"
#  OR open PowerShell in this folder and run: .\deploy.ps1
# ═══════════════════════════════════════════════════════

Write-Host ""
Write-Host "🎂  CakeStack.in — Deploying to Netlify..." -ForegroundColor Magenta
Write-Host ""

# Check Node is installed
if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
    Write-Host "❌  Node.js not found." -ForegroundColor Red
    Write-Host "    Download from https://nodejs.org and re-run this script." -ForegroundColor Red
    Pause
    exit 1
}

# Install Netlify CLI if not present
if (-not (Get-Command netlify -ErrorAction SilentlyContinue)) {
    Write-Host "📦  Installing Netlify CLI..." -ForegroundColor Yellow
    npm install -g netlify-cli
}

Write-Host "🔑  Opening Netlify login (browser will open)..." -ForegroundColor Cyan
netlify login

Write-Host ""
Write-Host "🚀  Deploying..." -ForegroundColor Green
netlify deploy --dir=. --prod

Write-Host ""
Write-Host "✅  Done! Your site is live." -ForegroundColor Green
Write-Host "    Next: point cakestack.in DNS to Netlify (see README)." -ForegroundColor Green
Write-Host ""
Pause
