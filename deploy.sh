#!/bin/bash
# ═══════════════════════════════════════════════════════
#  CakeStack.in — One-command Netlify deploy
#  Run this from the folder containing index.html
#  Works on Mac and Linux. Windows: use deploy.ps1
# ═══════════════════════════════════════════════════════

set -e

echo ""
echo "🎂  CakeStack.in — Deploying to Netlify..."
echo ""

# Check Node is installed
if ! command -v node &> /dev/null; then
  echo "❌  Node.js not found. Install it from https://nodejs.org then re-run this script."
  exit 1
fi

# Install Netlify CLI globally if not already installed
if ! command -v netlify &> /dev/null; then
  echo "📦  Installing Netlify CLI..."
  npm install -g netlify-cli
fi

echo "🔑  Opening Netlify login (browser will open)..."
netlify login

echo ""
echo "🚀  Deploying..."
netlify deploy --dir=. --prod

echo ""
echo "✅  Done! Your site is live."
echo "    Next: point cakestack.in DNS to Netlify (see README)."
echo ""
