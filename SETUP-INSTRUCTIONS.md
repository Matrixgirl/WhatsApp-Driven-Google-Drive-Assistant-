# WhatsApp-Driven Google Drive Assistant - Setup Instructions

## Overview

This project allows you to manage your Google Drive files through WhatsApp messages. You can list files, move them, delete them, and even get AI-powered summaries of documents.

## Prerequisites

- Docker and Docker Compose installed
- Node.js and npm installed
- A Twilio account (free trial available)
- An OpenAI account (requires payment method)
- A Google account with Google Drive access

## Quick Start Guide

### 1. Clone the Repository

If you haven't already, clone this repository to your local machine.

### 2. Set Up API Keys

Run the setup script to configure your API keys:

```powershell
# On Windows
powershell -ExecutionPolicy Bypass -File setup-api-keys.ps1
```

This script will guide you through setting up:
- Twilio API credentials
- OpenAI API key
- Google API credentials (optional)

### 3. Start the n8n Container

If the container isn't already running, start it with:

```bash
docker-compose up -d
```

### 4. Configure the n8n Workflow

1. Access the n8n web interface at http://localhost:5678
2. Log in with the default credentials:
   - Username: admin
   - Password: password
3. Import the workflow from the `workflow.json` file
4. Configure the credentials for each service as detailed in the [API Setup Guide](./API-SETUP-GUIDE.md)
5. Activate the workflow

### 5. Test the Setup

Run the test script to verify that all components are working correctly:

```bash
node test-setup.js
```

## Using the WhatsApp Assistant

Once set up, you can use the following commands in WhatsApp:

- `LIST /folder` - List files in a folder
- `DELETE /path/file.ext` - Delete a file (requires confirmation)
- `MOVE /source/file.ext /target` - Move a file to another location
- `SUMMARY /folder` - Get AI summaries of documents in a folder
- `CONFIRM DELETE /path/file.ext` - Confirm deletion
- `HELP` - Show the help message

## Troubleshooting

### API Connection Issues

If you're experiencing API connection issues:

1. Verify that your API keys are correct in the `.env` file
2. Make sure the Docker container is running
3. Check that the n8n workflow is properly configured with credentials
4. Restart the Docker container after making changes:
   ```bash
   docker-compose restart
   ```

### n8n Interface Access Issues

If you can't access the n8n interface:

1. Make sure the Docker container is running
2. Check that port 5678 is not being used by another application
3. Try accessing the interface at http://localhost:5678

### WhatsApp Connection Issues

If WhatsApp messages aren't being processed:

1. Verify that your Twilio WhatsApp Sandbox is set up correctly
2. Check that the webhook URL in Twilio points to your n8n instance
3. Make sure the n8n workflow is active

## Additional Resources

- [API Setup Guide](./API-SETUP-GUIDE.md) - Detailed instructions for setting up API keys
- [Twilio Documentation](https://www.twilio.com/docs) - Official Twilio documentation
- [OpenAI API Documentation](https://platform.openai.com/docs) - Official OpenAI API documentation
- [Google Drive API Documentation](https://developers.google.com/drive) - Official Google Drive API documentation
- [n8n Documentation](https://docs.n8n.io) - Official n8n documentation