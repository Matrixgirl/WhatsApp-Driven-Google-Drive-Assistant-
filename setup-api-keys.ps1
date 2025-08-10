# WhatsApp-Driven Google Drive Assistant - API Keys Setup Script
# This PowerShell script helps you set up the necessary API keys for the project

# Display welcome message
Write-Host "WhatsApp-Driven Google Drive Assistant - API Keys Setup" -ForegroundColor Cyan
Write-Host "=================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "This script will guide you through setting up the API keys for the project." -ForegroundColor White
Write-Host ""

# Load current .env file
$envPath = ".env"
$envContent = Get-Content $envPath -Raw

# Function to update .env file
function Update-EnvFile {
    param (
        [string]$key,
        [string]$value
    )
    
    $pattern = "$key=.*"
    $replacement = "$key=$value"
    $envContent = $envContent -replace $pattern, $replacement
    Set-Content -Path $envPath -Value $envContent
    Write-Host "Updated $key in .env file." -ForegroundColor Green
}

# Setup Twilio
Write-Host "Setting up Twilio API credentials..." -ForegroundColor Yellow
Write-Host "Please sign up for a Twilio account at https://www.twilio.com if you haven't already." -ForegroundColor White
Write-Host "Then navigate to the Twilio Console to get your Account SID and Auth Token." -ForegroundColor White
Write-Host ""

$twilioAccountSid = Read-Host "Enter your Twilio Account SID (starts with 'AC')"
if ($twilioAccountSid -ne "") {
    Update-EnvFile -key "TWILIO_ACCOUNT_SID" -value $twilioAccountSid
}

$twilioAuthToken = Read-Host "Enter your Twilio Auth Token"
if ($twilioAuthToken -ne "") {
    Update-EnvFile -key "TWILIO_AUTH_TOKEN" -value $twilioAuthToken
}

# Setup OpenAI
Write-Host ""
Write-Host "Setting up OpenAI API credentials..." -ForegroundColor Yellow
Write-Host "Please sign up for an OpenAI account at https://platform.openai.com if you haven't already." -ForegroundColor White
Write-Host "Then navigate to https://platform.openai.com/api-keys to create an API key." -ForegroundColor White
Write-Host ""

$openaiApiKey = Read-Host "Enter your OpenAI API key (starts with 'sk-')"
if ($openaiApiKey -ne "") {
    Update-EnvFile -key "OPENAI_API_KEY" -value $openaiApiKey
}

# Setup Google API (optional)
Write-Host ""
Write-Host "Setting up Google API credentials (optional)..." -ForegroundColor Yellow
Write-Host "You can set up Google API credentials in the n8n interface later." -ForegroundColor White
Write-Host "If you already have Google API credentials, you can enter them now." -ForegroundColor White
Write-Host ""

$setupGoogle = Read-Host "Do you want to set up Google API credentials now? (y/n)"
if ($setupGoogle -eq "y") {
    $googleClientId = Read-Host "Enter your Google Client ID"
    if ($googleClientId -ne "") {
        Update-EnvFile -key "GOOGLE_CLIENT_ID" -value $googleClientId
    }
    
    $googleClientSecret = Read-Host "Enter your Google Client Secret"
    if ($googleClientSecret -ne "") {
        Update-EnvFile -key "GOOGLE_CLIENT_SECRET" -value $googleClientSecret
    }
    
    $googleSheetId = Read-Host "Enter your Google Sheet ID (for logging)"
    if ($googleSheetId -ne "") {
        Update-EnvFile -key "GOOGLE_SHEET_ID" -value $googleSheetId
    }
}

# Restart Docker container
Write-Host ""
Write-Host "Restarting Docker container to apply changes..." -ForegroundColor Yellow
docker-compose restart

# Test setup
Write-Host ""
Write-Host "Testing API connections..." -ForegroundColor Yellow
node test-setup.js

# Open n8n interface
Write-Host ""
Write-Host "Opening n8n web interface..." -ForegroundColor Yellow
Start-Process "http://localhost:5678"

Write-Host ""
Write-Host "Setup complete!" -ForegroundColor Green
Write-Host "Please follow the instructions in API-SETUP-GUIDE.md to configure the n8n workflow." -ForegroundColor White
Write-Host "Remember to log in to n8n with username 'admin' and password 'password'." -ForegroundColor White