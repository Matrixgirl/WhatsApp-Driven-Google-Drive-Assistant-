#!/bin/bash

# Helper script to set up Google API credentials

echo "WhatsApp-Driven Google Drive Assistant - Google API Setup Helper"
echo "==========================================================="
echo ""
echo "This script will guide you through setting up the necessary Google API credentials."
echo ""

# Check if gcloud CLI is installed
if ! command -v gcloud &> /dev/null; then
    echo "Google Cloud SDK (gcloud) is not installed."
    echo "Please install it from: https://cloud.google.com/sdk/docs/install"
    echo "Then run this script again."
    exit 1
fi

# Check if user is logged in
ACCOUNT=$(gcloud config get-value account 2>/dev/null)
if [ -z "$ACCOUNT" ]; then
    echo "You need to log in to Google Cloud first."
    gcloud auth login
fi

# Create a new project or select existing one
echo ""
echo "Do you want to create a new Google Cloud project or use an existing one?"
echo "1. Create a new project"
echo "2. Use an existing project"
read -p "Enter your choice (1/2): " PROJECT_CHOICE

if [ "$PROJECT_CHOICE" == "1" ]; then
    read -p "Enter a name for your new project: " PROJECT_NAME
    PROJECT_ID=$(echo "$PROJECT_NAME" | tr '[:upper:]' '[:lower:]' | tr ' ' '-')
    echo "Creating project $PROJECT_NAME ($PROJECT_ID)..."
    gcloud projects create $PROJECT_ID --name="$PROJECT_NAME"
    gcloud config set project $PROJECT_ID
else
    gcloud projects list
    read -p "Enter the project ID from the list above: " PROJECT_ID
    gcloud config set project $PROJECT_ID
fi

# Enable required APIs
echo ""
echo "Enabling required Google APIs..."
gcloud services enable drive.googleapis.com sheets.googleapis.com

# Create OAuth consent screen
echo ""
echo "Setting up OAuth consent screen..."
echo "1. External (for personal projects)"
echo "2. Internal (for Google Workspace organizations only)"
read -p "Enter your choice (1/2): " CONSENT_CHOICE

USER_TYPE="external"
if [ "$CONSENT_CHOICE" == "2" ]; then
    USER_TYPE="internal"
fi

echo "Please go to the following URL and set up your OAuth consent screen:"
echo "https://console.cloud.google.com/apis/credentials/consent?project=$PROJECT_ID"
echo ""
echo "Use the following settings:"
echo "- User Type: $USER_TYPE"
echo "- App name: WhatsApp Drive Assistant"
echo "- User support email: Your email"
echo "- Developer contact information: Your email"
echo ""
echo "For scopes, add:"
echo "- https://www.googleapis.com/auth/drive"
echo "- https://www.googleapis.com/auth/spreadsheets"
echo ""
read -p "Press Enter when you have completed the OAuth consent screen setup..." 

# Create OAuth credentials
echo ""
echo "Creating OAuth 2.0 credentials..."
echo "Please go to the following URL and create OAuth 2.0 credentials:"
echo "https://console.cloud.google.com/apis/credentials?project=$PROJECT_ID"
echo ""
echo "Use the following settings:"
echo "- Application type: Web application"
echo "- Name: WhatsApp Drive Assistant"
echo "- Authorized redirect URIs: https://your-domain.com:5678/rest/oauth2-credential/callback"
echo "  (Replace 'your-domain.com' with your actual domain)"
echo ""
read -p "Press Enter when you have created the OAuth credentials..." 

echo ""
read -p "Enter the Client ID from the credentials page: " CLIENT_ID
read -p "Enter the Client Secret from the credentials page: " CLIENT_SECRET

# Create a Google Sheet for logging
echo ""
echo "Creating a Google Sheet for logging..."
echo "Please go to https://sheets.google.com and create a new spreadsheet."
echo "Name it 'WhatsApp Drive Assistant Logs'"
echo "Add the following headers to the first row:"
echo "- A1: Timestamp"
echo "- B1: User"
echo "- C1: Command"
echo "- D1: Path"
echo "- E1: Status"
echo ""
read -p "Press Enter when you have created the spreadsheet..." 

echo ""
echo "Get the spreadsheet ID from the URL. The URL looks like:"
echo "https://docs.google.com/spreadsheets/d/SPREADSHEET_ID/edit"
read -p "Enter the spreadsheet ID: " SHEET_ID

# Save credentials to .env file
echo ""
echo "Saving credentials to .env file..."
cat > .env << EOL
# n8n Environment Variables

# Core n8n settings
N8N_ENCRYPTION_KEY=$(openssl rand -hex 24)
N8N_PROTOCOL=https
N8N_HOST=your-domain.com
N8N_PORT=5678
N8N_WEBHOOK_URL=https://your-domain.com:5678/

# Google API credentials
GOOGLE_CLIENT_ID=$CLIENT_ID
GOOGLE_CLIENT_SECRET=$CLIENT_SECRET
GOOGLE_SHEET_ID=$SHEET_ID

# Add your Twilio and OpenAI credentials here
TWILIO_ACCOUNT_SID=your-twilio-account-sid
TWILIO_AUTH_TOKEN=your-twilio-auth-token
OPENAI_API_KEY=your-openai-api-key
EOL

echo ""
echo "Setup complete! Your Google API credentials have been saved to .env file."
echo "Please update the following in the .env file:"
echo "- N8N_HOST and N8N_WEBHOOK_URL with your actual domain"
echo "- Add your Twilio and OpenAI credentials"
echo ""
echo "Next steps:"
echo "1. Update the workflow.json file with your Google Sheet ID"
echo "2. Run 'docker-compose up -d' to start n8n"
echo "3. Import the workflow.json file into n8n"
echo "4. Configure the credentials in n8n"
echo ""
echo "Thank you for using the WhatsApp Drive Assistant setup helper!"