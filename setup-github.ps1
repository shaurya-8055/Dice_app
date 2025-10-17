# Quick GitHub Setup Script for Windows PowerShell
# Run this script to quickly push your project to GitHub

Write-Host "🎲 Flutter Multiplayer Dice Game - GitHub Setup" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

# Check if git is installed
if (!(Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Git is not installed. Please install Git first." -ForegroundColor Red
    Write-Host "Download from: https://git-scm.com/download/win" -ForegroundColor Yellow
    exit
}

Write-Host "✅ Git is installed" -ForegroundColor Green
Write-Host ""

# Get GitHub username
$username = Read-Host "Enter your GitHub username"

if ([string]::IsNullOrWhiteSpace($username)) {
    Write-Host "❌ Username cannot be empty!" -ForegroundColor Red
    exit
}

$repoName = "flutter-multiplayer-dice-game"

Write-Host ""
Write-Host "Repository will be created at:" -ForegroundColor Yellow
Write-Host "https://github.com/$username/$repoName" -ForegroundColor Cyan
Write-Host ""

# Confirm
$confirm = Read-Host "Continue? (y/n)"
if ($confirm -ne "y") {
    Write-Host "Operation cancelled." -ForegroundColor Yellow
    exit
}

Write-Host ""
Write-Host "📝 Step 1: Initializing Git repository..." -ForegroundColor Cyan

# Initialize git if not already initialized
if (!(Test-Path ".git")) {
    git init
    Write-Host "✅ Git repository initialized" -ForegroundColor Green
} else {
    Write-Host "✅ Git repository already exists" -ForegroundColor Green
}

Write-Host ""
Write-Host "📝 Step 2: Adding files to Git..." -ForegroundColor Cyan
git add .

Write-Host ""
Write-Host "📝 Step 3: Creating commit..." -ForegroundColor Cyan
git commit -m "Initial commit: Multiplayer Dice Game with scoring system"

Write-Host ""
Write-Host "📝 Step 4: Setting up remote..." -ForegroundColor Cyan

# Check if remote already exists
$remoteExists = git remote get-url origin 2>$null
if ($remoteExists) {
    Write-Host "⚠️  Remote 'origin' already exists. Removing..." -ForegroundColor Yellow
    git remote remove origin
}

$repoUrl = "https://github.com/$username/$repoName.git"
git remote add origin $repoUrl
Write-Host "✅ Remote added: $repoUrl" -ForegroundColor Green

Write-Host ""
Write-Host "📝 Step 5: Renaming branch to main..." -ForegroundColor Cyan
git branch -M main

Write-Host ""
Write-Host "================================================" -ForegroundColor Cyan
Write-Host "⚠️  IMPORTANT: Before pushing, make sure you:" -ForegroundColor Yellow
Write-Host "   1. Created the repository on GitHub:" -ForegroundColor Yellow
Write-Host "      https://github.com/new" -ForegroundColor Cyan
Write-Host "   2. Repository name: $repoName" -ForegroundColor Cyan
Write-Host "   3. Do NOT initialize with README, .gitignore, or license" -ForegroundColor Yellow
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

$push = Read-Host "Ready to push? (y/n)"
if ($push -eq "y") {
    Write-Host ""
    Write-Host "📝 Step 6: Pushing to GitHub..." -ForegroundColor Cyan
    git push -u origin main
    
    Write-Host ""
    Write-Host "================================================" -ForegroundColor Green
    Write-Host "🎉 Success! Your project is now on GitHub!" -ForegroundColor Green
    Write-Host "================================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "View your repository at:" -ForegroundColor Cyan
    Write-Host "https://github.com/$username/$repoName" -ForegroundColor Cyan
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "To push manually later, run:" -ForegroundColor Yellow
    Write-Host "git push -u origin main" -ForegroundColor Cyan
    Write-Host ""
}

Write-Host "📚 For more details, see GITHUB_SETUP.md" -ForegroundColor Cyan
Write-Host ""
