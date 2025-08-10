@echo off
setlocal enabledelayedexpansion

echo WhatsApp-Driven Google Drive Assistant - Windows Setup Helper
echo =========================================================
echo.
echo This script will guide you through setting up the WhatsApp Drive Assistant on Windows.
echo.

:: Create .env file if it doesn't exist
if not exist .env (
    echo Creating .env file...
    echo # n8n Environment Variables > .env
    echo. >> .env
    echo # Core n8n settings >> .env
    echo N8N_ENCRYPTION_KEY=generate-a-random-key >> .env
    echo N8N_PROTOCOL=https >> .env
    echo N8N_HOST=your-domain.com >> .env
    echo N8N_PORT=5678 >> .env
    echo N8N_WEBHOOK_URL=https://your-domain.com:5678/ >> .env
    echo. >> .env
)

:: Setup Twilio
echo.
echo Setting up Twilio WhatsApp Sandbox...
echo.
echo Please sign up for a Twilio account at https://www.twilio.com if you haven't already.
echo Then navigate to the Twilio Console to get your Account SID and Auth Token.
echo.

set /p ACCOUNT_SID=Enter your Twilio Account SID: 
set /p AUTH_TOKEN=Enter your Twilio Auth Token: 
set /p WHATSAPP_NUMBER=Enter your WhatsApp Sandbox number (e.g., +14155238886): 
set /p JOIN_CODE=Enter the join code (e.g., join-example): 

echo.
echo Updating .env file with Twilio credentials...
echo. >> .env
echo # Twilio credentials >> .env
echo TWILIO_ACCOUNT_SID=%ACCOUNT_SID% >> .env
echo TWILIO_AUTH_TOKEN=%AUTH_TOKEN% >> .env
echo TWILIO_WHATSAPP_NUMBER=%WHATSAPP_NUMBER% >> .env
echo TWILIO_JOIN_CODE=%JOIN_CODE% >> .env
echo. >> .env

:: Setup Google API
echo.
echo Setting up Google API credentials...
echo.
echo Please go to https://console.cloud.google.com and create a new project.
echo Then enable the Google Drive API and Google Sheets API.
echo.
echo Create OAuth 2.0 credentials (Web application type) with the following settings:
echo - Authorized redirect URIs: https://your-domain.com:5678/rest/oauth2-credential/callback
echo   (Replace 'your-domain.com' with your actual domain)
echo.

set /p CLIENT_ID=Enter your Google Client ID: 
set /p CLIENT_SECRET=Enter your Google Client Secret: 

echo.
echo Create a Google Sheet for logging with the following headers:
echo - A1: Timestamp
echo - B1: User
echo - C1: Command
echo - D1: Path
echo - E1: Status
echo.
echo Get the spreadsheet ID from the URL. The URL looks like:
echo https://docs.google.com/spreadsheets/d/SPREADSHEET_ID/edit
echo.

set /p SHEET_ID=Enter the spreadsheet ID: 

echo.
echo Updating .env file with Google API credentials...
echo # Google API credentials >> .env
echo GOOGLE_CLIENT_ID=%CLIENT_ID% >> .env
echo GOOGLE_CLIENT_SECRET=%CLIENT_SECRET% >> .env
echo GOOGLE_SHEET_ID=%SHEET_ID% >> .env
echo. >> .env

:: Setup OpenAI
echo.
echo Setting up OpenAI API for document summarization...
echo.
echo Please sign up for an OpenAI account at https://platform.openai.com if you haven't already.
echo Then navigate to https://platform.openai.com/api-keys to create an API key.
echo.

set /p API_KEY=Enter your OpenAI API key: 

echo.
echo Updating .env file with OpenAI credentials...
echo # OpenAI credentials >> .env
echo OPENAI_API_KEY=%API_KEY% >> .env
echo OPENAI_MODEL=gpt-4o >> .env
echo. >> .env

:: Update workflow.json with Google Sheet ID
echo.
echo Updating workflow.json with Google Sheet ID...
if exist workflow.json (
    powershell -Command "(Get-Content workflow.json) -replace 'GOOGLE_SHEET_ID', '%SHEET_ID%' | Set-Content workflow.json"
    echo workflow.json updated with Google Sheet ID: %SHEET_ID%
) else (
    echo workflow.json not found. Please update it manually.
)

:: Setup Docker
echo.
echo Checking if Docker is installed...
where docker >nul 2>nul
if %errorlevel% neq 0 (
    echo Docker is not installed. Please install Docker Desktop from:
    echo https://www.docker.com/products/docker-desktop
    echo Then run this script again.
    goto :end
)

echo.
echo Docker is installed. You can start n8n using Docker Compose.
echo.

:: Instructions for next steps
echo Setup complete! Your WhatsApp Drive Assistant is now configured.
echo.
echo Next steps:
echo 1. Update the N8N_HOST and N8N_WEBHOOK_URL in .env with your actual domain
echo 2. Run 'docker-compose up -d' to start n8n
echo 3. Access the n8n web interface at https://your-domain.com:5678/
echo 4. Import the workflow.json file into n8n
echo 5. Configure the credentials in n8n
echo 6. Set up the Twilio WhatsApp Sandbox webhook to:
echo    https://your-domain.com:5678/webhook/whatsapp-webhook
echo.
echo Thank you for using the WhatsApp Drive Assistant setup helper!

:end
pause