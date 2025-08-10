# WhatsApp-Driven Google Drive Assistant - Workflow Setup Script

# Display welcome message
Write-Host "\n===================================================" -ForegroundColor Cyan
Write-Host "WhatsApp-Driven Google Drive Assistant - Setup" -ForegroundColor Cyan
Write-Host "===================================================\n" -ForegroundColor Cyan

# Check if n8n is running
Write-Host "Checking if n8n is running..." -ForegroundColor Yellow
try {
    $response = Invoke-WebRequest -Uri "http://localhost:5678/healthz" -TimeoutSec 5
    if ($response.StatusCode -eq 200) {
        Write-Host "✅ n8n is running and accessible!" -ForegroundColor Green
    } else {
        Write-Host "⚠️ n8n health check returned an unexpected status: $($response.StatusCode)" -ForegroundColor Yellow
    }
} catch {
    Write-Host "⚠️ Could not connect to n8n. Make sure it is running." -ForegroundColor Red
    Write-Host "   Error: $($_.Exception.Message)" -ForegroundColor Red
    
    # Ask if user wants to start n8n
    $startN8n = Read-Host "Would you like to start n8n now? (y/n)"
    if ($startN8n -eq "y") {
        Write-Host "Starting n8n..." -ForegroundColor Yellow
        docker-compose up -d
        Write-Host "Waiting for n8n to start..." -ForegroundColor Yellow
        Start-Sleep -Seconds 10
    } else {
        Write-Host "Please start n8n manually using 'docker-compose up -d' and run this script again." -ForegroundColor Yellow
        exit
    }
}

# Run the test-setup.js script to verify API connections
Write-Host "\nVerifying API connections..." -ForegroundColor Yellow
node test-setup.js

# Open n8n in browser
Write-Host "\nOpening n8n in your browser..." -ForegroundColor Yellow
Start-Process "http://localhost:5678"

# Display instructions for setting up the workflow
Write-Host "\n===================================================" -ForegroundColor Cyan
Write-Host "Setting up the Workflow in n8n" -ForegroundColor Cyan
Write-Host "===================================================\n" -ForegroundColor Cyan

Write-Host "Follow these steps to set up the workflow in n8n:" -ForegroundColor White
Write-Host "\n1. Log in to n8n with the following credentials:" -ForegroundColor White
Write-Host "   Username: admin" -ForegroundColor White
Write-Host "   Password: password" -ForegroundColor White

Write-Host "\n2. Import the workflow:" -ForegroundColor White
Write-Host "   a. Click on 'Workflows' in the left sidebar" -ForegroundColor White
Write-Host "   b. Click the 'Import from file' button" -ForegroundColor White
Write-Host "   c. Select the 'workflow.json' file from this directory" -ForegroundColor White
Write-Host "   d. Click 'Import'" -ForegroundColor White

Write-Host "\n3. Configure the credentials:" -ForegroundColor White
Write-Host "   a. Click on each node that requires credentials" -ForegroundColor White
Write-Host "   b. For Twilio nodes, create new credentials using your Twilio Account SID and Auth Token" -ForegroundColor White
Write-Host "   c. For Google Drive nodes, create new credentials and follow the OAuth2 authentication process" -ForegroundColor White
Write-Host "   d. For OpenAI nodes, create new credentials using your OpenAI API key" -ForegroundColor White

Write-Host "\n4. Activate the workflow:" -ForegroundColor White
Write-Host "   a. Click the 'Activate' toggle in the top-right corner" -ForegroundColor White
Write-Host "   b. The workflow is now ready to use!" -ForegroundColor White

Write-Host "\n5. Test the workflow:" -ForegroundColor White
Write-Host "   a. Send a message to your Twilio WhatsApp number with the command 'HELP'" -ForegroundColor White
Write-Host "   b. You should receive a response with available commands" -ForegroundColor White

Write-Host "\n===================================================" -ForegroundColor Cyan
Write-Host "For more detailed instructions, refer to the API-SETUP-GUIDE.md file." -ForegroundColor White
Write-Host "===================================================\n" -ForegroundColor Cyan