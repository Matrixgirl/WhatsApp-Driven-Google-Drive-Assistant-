# WhatsApp-Driven Google Drive Assistant - Run Project Script

# Display welcome message
Write-Host "\n===================================================" -ForegroundColor Cyan
Write-Host "WhatsApp-Driven Google Drive Assistant - Run Project" -ForegroundColor Cyan
Write-Host "===================================================\n" -ForegroundColor Cyan

# Check if Docker is running
Write-Host "Checking if Docker is running..." -ForegroundColor Yellow
try {
    $dockerStatus = docker info 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ Docker is not running. Please start Docker Desktop and try again." -ForegroundColor Red
        exit 1
    }
    Write-Host "✅ Docker is running." -ForegroundColor Green
} catch {
    Write-Host "❌ Docker is not installed or not running. Please install Docker Desktop and try again." -ForegroundColor Red
    exit 1
}

# Check if n8n container is running
Write-Host "\nChecking if n8n container is running..." -ForegroundColor Yellow
$n8nContainer = docker-compose ps -q n8n
if (-not $n8nContainer) {
    Write-Host "n8n container is not running. Starting it now..." -ForegroundColor Yellow
    docker-compose up -d
    Write-Host "Waiting for n8n to start..." -ForegroundColor Yellow
    Start-Sleep -Seconds 10
} else {
    Write-Host "✅ n8n container is already running." -ForegroundColor Green
}

# Run the test-setup.js script to verify API connections
Write-Host "\nVerifying API connections..." -ForegroundColor Yellow
node test-setup.js

# Open n8n in browser
Write-Host "\nOpening n8n in your browser..." -ForegroundColor Yellow
Start-Process "http://localhost:5678"

# Display instructions for using the application
Write-Host "\n===================================================" -ForegroundColor Cyan
Write-Host "Using the WhatsApp-Driven Google Drive Assistant" -ForegroundColor Cyan
Write-Host "===================================================\n" -ForegroundColor Cyan

Write-Host "Your WhatsApp-Driven Google Drive Assistant is now running!" -ForegroundColor Green
Write-Host "\nAvailable Commands:" -ForegroundColor White
Write-Host "  • LIST /folder - List files in a folder" -ForegroundColor White
Write-Host "  • DELETE /path/file.ext - Delete a file (requires confirmation)" -ForegroundColor White
Write-Host "  • MOVE /source/file.ext /target - Move a file to another location" -ForegroundColor White
Write-Host "  • SUMMARY /folder - Get AI summaries of documents in a folder" -ForegroundColor White
Write-Host "  • CONFIRM DELETE /path/file.ext - Confirm deletion" -ForegroundColor White
Write-Host "  • HELP - Show available commands" -ForegroundColor White

Write-Host "\nTo stop the application, press Ctrl+C and then run:" -ForegroundColor White
Write-Host "  docker-compose down" -ForegroundColor White

Write-Host "\n===================================================" -ForegroundColor Cyan
Write-Host "For more information, refer to the README.md file." -ForegroundColor White
Write-Host "===================================================\n" -ForegroundColor Cyan

# Keep the script running to maintain the container
Write-Host "Press Ctrl+C to exit..." -ForegroundColor Yellow
try {
    while ($true) {
        Start-Sleep -Seconds 10
    }
} finally {
    Write-Host "\nExiting..." -ForegroundColor Yellow
}