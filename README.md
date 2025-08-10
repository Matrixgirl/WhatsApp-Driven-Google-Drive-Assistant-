# WhatsApp-Driven Google Drive Assistant

A powerful n8n workflow that allows you to manage your Google Drive files through WhatsApp messages. This project integrates Twilio, Google Drive, and OpenAI to provide a seamless file management experience.

## Features

- **WhatsApp Integration**: Receive and process commands via WhatsApp
- **Google Drive Operations**: List, delete, and move files in Google Drive
- **AI Summarization**: Generate concise summaries of documents using OpenAI GPT-4o
- **Safety Measures**: Confirmation required for destructive operations
- **Audit Logging**: All operations are logged in a Google Sheet

## Commands

- `LIST /folder` - List files in a folder
- `DELETE /path/file.ext` - Delete a file (requires confirmation)
- `MOVE /source/file.ext /target` - Move a file to another location
- `SUMMARY /folder` - Get AI summaries of documents in a folder
- `CONFIRM DELETE /path/file.ext` - Confirm deletion
- `HELP` - Show available commands

## Prerequisites

- Docker and Docker Compose
- Node.js (v14 or later)
- Twilio account with WhatsApp Sandbox
- Google account with Google Drive API enabled
- OpenAI API key

## Quick Start

1. Clone this repository
2. Run the setup script:

```powershell
.\setup-workflow.ps1
```

This script will:
- Verify that n8n is running
- Test your API connections
- Open n8n in your browser
- Guide you through importing and configuring the workflow

## Manual Setup

### 1. Environment Variables

Create a `.env` file with the following variables:

```
# n8n Environment Variables
N8N_ENCRYPTION_KEY=your-encryption-key
N8N_PROTOCOL=http
N8N_HOST=localhost
N8N_PORT=5678
N8N_WEBHOOK_URL=http://localhost:5678/

# Twilio credentials
TWILIO_ACCOUNT_SID=your-account-sid
TWILIO_AUTH_TOKEN=your-auth-token

# Google API credentials
GOOGLE_CLIENT_ID=your-client-id
GOOGLE_CLIENT_SECRET=your-client-secret
GOOGLE_SHEET_ID=your-sheet-id

# OpenAI API key
OPENAI_API_KEY=your-api-key
OPENAI_MODEL=gpt-4o
```

### 2. Start n8n

```bash
docker-compose up -d
```

### 3. Test API Connections

```bash
node test-setup.js
```

### 4. Import and Configure the Workflow

1. Open n8n at http://localhost:5678
2. Log in with username `admin` and password `password`
3. Import the workflow from `workflow.json`
4. Configure credentials for Twilio, Google Drive, and OpenAI
5. Activate the workflow

### 5. Set up API Services

#### Google Drive API

1. Go to the [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project
3. Enable the Google Drive API
4. Create OAuth 2.0 credentials (Web application type)
5. Add authorized redirect URIs: `http://localhost:5678/rest/oauth2-credential/callback`
6. Note down your Client ID and Client Secret

#### Twilio for WhatsApp

1. Sign up for a [Twilio account](https://www.twilio.com/)
2. Navigate to the WhatsApp Sandbox
3. Follow the instructions to connect your WhatsApp to the Sandbox
4. Note down your Account SID and Auth Token

#### OpenAI API

1. Sign up for an [OpenAI account](https://platform.openai.com/)
2. Generate an API key
3. Note down the API key

## Troubleshooting

### API Connection Issues

If you encounter API connection issues:

1. Verify your API keys in the `.env` file
2. Restart n8n: `docker-compose restart`
3. Run the test script again: `node test-setup.js`

### Workflow Not Responding

If the workflow is not responding to WhatsApp messages:

1. Check if the workflow is activated in n8n
2. Verify that your Twilio WhatsApp Sandbox is set up correctly
3. Check the n8n logs: `docker-compose logs n8n`

## Security Considerations

- Keep your API keys and credentials secure
- Use HTTPS for production deployments
- Limit Google Drive API scopes to only what's needed
- Consider implementing additional authentication for the webhook

## Additional Resources

- [Twilio WhatsApp API Documentation](https://www.twilio.com/docs/whatsapp)
- [Google Drive API Documentation](https://developers.google.com/drive/api/v3/about-sdk)
- [OpenAI API Documentation](https://platform.openai.com/docs/api-reference)
- [n8n Documentation](https://docs.n8n.io/)

## License

This project is licensed under the MIT License - see the LICENSE file for details.