# WhatsApp-Driven Google Drive Assistant - Setup Guide

This guide will help you set up the required API keys for the WhatsApp-Driven Google Drive Assistant.

## Prerequisites

- Docker installed on your system
- A Twilio account (free trial works)
- An OpenAI account with API access
- A Google Cloud Platform account

## Setting Up API Keys

### 1. Twilio API Setup

1. **Create a Twilio Account**:
   - Go to [Twilio's website](https://www.twilio.com/) and sign up for an account
   - Verify your email and phone number

2. **Get Your Account SID and Auth Token**:
   - Log in to the [Twilio Console](https://console.twilio.com/)
   - Your Account SID and Auth Token are displayed on the dashboard
   - These credentials act as your username and password for the Twilio API

3. **Set Up WhatsApp Sandbox**:
   - In the Twilio Console, navigate to Messaging → Try it out → Send a WhatsApp message
   - Follow the instructions to connect your WhatsApp to the Sandbox
   - Note the WhatsApp Sandbox number and join code

4. **Update Your .env File**:
   - Open the `.env` file in this project
   - Replace the placeholder values with your actual credentials:
     ```
     TWILIO_ACCOUNT_SID=your_account_sid_here
     TWILIO_AUTH_TOKEN=your_auth_token_here
     ```

### 2. OpenAI API Setup

1. **Create an OpenAI Account**:
   - Go to [OpenAI's platform](https://platform.openai.com/) and sign up
   - Complete the account verification process

2. **Generate an API Key**:
   - Navigate to [API Keys](https://platform.openai.com/api-keys)
   - Click on "Create new secret key"
   - Give your key a name (e.g., "WhatsApp Drive Assistant")
   - Copy the generated API key (note that you won't be able to see it again)

3. **Update Your .env File**:
   - Open the `.env` file in this project
   - Replace the placeholder value with your actual API key:
     ```
     OPENAI_API_KEY=your_api_key_here
     ```
   - The model is already set to "gpt-4o" but will automatically fall back to other models if gpt-4o isn't available for your account

### 3. Google API Setup

1. **Create a Google Cloud Project**:
   - Go to the [Google Cloud Console](https://console.cloud.google.com/)
   - Create a new project

2. **Enable Required APIs**:
   - Enable the Google Drive API
   - Enable the Google Sheets API

3. **Create OAuth 2.0 Credentials**:
   - Go to APIs & Services → Credentials
   - Create OAuth 2.0 credentials (Web application type)
   - Add authorized redirect URIs: `http://localhost:5678/rest/oauth2-credential/callback`
   - Note down your Client ID and Client Secret

4. **Create a Google Sheet for Logging**:
   - Create a new Google Sheet
   - Add the following headers in row 1: Timestamp, User, Command, Path, Status
   - Get the spreadsheet ID from the URL (it's the long string in the URL between /d/ and /edit)

5. **Update Your .env File**:
   - Open the `.env` file in this project
   - Replace the placeholder values with your actual credentials:
     ```
     GOOGLE_CLIENT_ID=your_client_id_here
     GOOGLE_CLIENT_SECRET=your_client_secret_here
     GOOGLE_SHEET_ID=your_sheet_id_here
     ```

## Starting the Application

1. **Start the Docker Container**:
   ```bash
   docker-compose up -d
   ```

2. **Access the n8n Web Interface**:
   - Open your browser and go to `http://localhost:5678/`
   - Log in with the credentials (default: admin/password)

3. **Configure the Workflow**:
   - In the n8n web interface, go to the imported "WhatsApp-Driven Google Drive Assistant" workflow
   - Update the credentials for each node (Twilio, Google Drive, Google Sheets, OpenAI)
   - Save and activate the workflow

## Testing the Setup

After setting up all the API keys and starting the application:

1. **Run the Test Script**:
   ```bash
   node test-setup.js
   ```

2. **Check for Successful Connections**:
   - All tests should pass (Twilio API, Google APIs, OpenAI API, n8n)
   - If any test fails, check the error message and verify your credentials

3. **Test the WhatsApp Integration**:
   - Send a message to your Twilio WhatsApp Sandbox number
   - Try the `HELP` command to see available commands

## Troubleshooting

- **Twilio API Connection Fails**: Verify your Account SID and Auth Token
- **OpenAI API Connection Fails**: Check that your API key is correct and has not expired
- **Google API Issues**: Ensure you've enabled the correct APIs and set up OAuth correctly
- **n8n Connection Issues**: Make sure the Docker container is running (`docker-compose ps`)

## Next Steps

Once everything is set up correctly:

1. Customize the workflow in n8n if needed
2. Set up a proper domain and SSL for production use
3. Consider implementing additional security measures

For more information, refer to the main README.md file and the official documentation for each service.