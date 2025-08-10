# API Setup Guide for WhatsApp-Driven Google Drive Assistant

This guide will help you set up the necessary API keys for the WhatsApp-Driven Google Drive Assistant.

## Prerequisites

- A Twilio account (free trial available)
- An OpenAI account (requires payment method)
- A Google account with Google Drive access

## 1. Setting up Twilio API

### Step 1: Create a Twilio Account
1. Go to [Twilio's website](https://www.twilio.com) and sign up for an account
2. Verify your email address and phone number

### Step 2: Get Your Twilio Credentials
1. Log in to the [Twilio Console](https://console.twilio.com)
2. On the dashboard, you'll find your **Account SID** and **Auth Token**
3. Copy these values

### Step 3: Set Up WhatsApp Sandbox (Optional for Testing)
1. In the Twilio Console, navigate to Messaging > Try it out > Send a WhatsApp message
2. Follow the instructions to join your sandbox by sending a WhatsApp message to the provided number

## 2. Setting up OpenAI API

### Step 1: Create an OpenAI Account
1. Go to [OpenAI's website](https://platform.openai.com) and sign up for an account
2. Add a payment method (required for API access)

### Step 2: Generate an API Key
1. Navigate to [API Keys](https://platform.openai.com/api-keys)
2. Click "Create new secret key"
3. Give your key a name (e.g., "WhatsApp Assistant")
4. Copy the API key (you won't be able to see it again)

## 3. Update Your Environment Variables

### Step 1: Edit the .env File
1. Open the `.env` file in the project directory
2. Replace the placeholder values with your actual API keys:

```
# Twilio credentials
TWILIO_ACCOUNT_SID=your_account_sid_here
TWILIO_AUTH_TOKEN=your_auth_token_here

# OpenAI API key
OPENAI_API_KEY=your_openai_api_key_here
```

### Step 2: Restart the Application
1. After updating the `.env` file, restart the Docker container:
```
docker-compose restart
```

## 4. Verify Your Setup

Run the test script to verify that your API connections are working:

```
node test-setup.js
```

If all tests pass, you're ready to use the WhatsApp-Driven Google Drive Assistant!

## 5. Configure n8n Workflow

1. Access the n8n web interface at http://localhost:5678
2. Log in with the default credentials (username: admin, password: password)
3. Import the workflow from the `workflow.json` file
4. Configure the credentials for each service:

   ### Twilio Credentials
   1. In the n8n interface, click on the Twilio node in the workflow
   2. Click "Create New" under the credentials dropdown
   3. Enter your Twilio Account SID and Auth Token
   4. Click "Save" to store the credentials

   ### OpenAI Credentials
   1. In the n8n interface, click on the OpenAI node in the workflow
   2. Click "Create New" under the credentials dropdown
   3. Enter your OpenAI API key
   4. Click "Save" to store the credentials

   ### Google Drive Credentials
   1. In the n8n interface, click on the Google Drive node in the workflow
   2. Click "Create New" under the credentials dropdown
   3. Follow the OAuth2 authentication process to connect your Google account
   4. Allow the necessary permissions for Google Drive access

5. Activate the workflow by toggling the "Active" switch in the top-right corner

## Troubleshooting

### Twilio API Connection Failed
- Verify that your Account SID and Auth Token are correct
- Ensure your Twilio account is active and not suspended
- Check if your free trial has expired

### OpenAI API Connection Failed
- Verify that your API key is correct and active
- Check if you have sufficient credits in your OpenAI account
- Ensure your payment method is valid

### n8n Connection Issues
- Make sure the n8n container is running (`docker ps`)
- Check the n8n logs for any errors (`docker logs secondtask-n8n-1`)
- Verify that the n8n URL is accessible in your browser