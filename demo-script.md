# WhatsApp-Driven Google Drive Assistant Demo Script

This document provides a script for recording a demo video of the WhatsApp-Driven Google Drive Assistant. The video should be under 5 minutes and demonstrate the key features of the application.

## Setup Before Recording

1. Ensure the n8n workflow is running and properly configured
2. Have your WhatsApp ready and connected to the Twilio Sandbox
3. Prepare some test files in your Google Drive:
   - Create a folder called "ProjectX" with some PDF and text files
   - Create another folder called "Archive"
4. Have the architecture diagram open for reference

## Demo Script

### Introduction (30 seconds)

"Hello! Today I'm demonstrating the WhatsApp-Driven Google Drive Assistant, which allows users to interact with their Google Drive through simple WhatsApp commands. This solution uses n8n workflows to connect WhatsApp via Twilio to Google Drive and leverages OpenAI for document summarization."

### Feature 1: Help Command (30 seconds)

1. Send the message "HELP" to the WhatsApp Sandbox number
2. Show the response with available commands
3. Explain: "The HELP command provides users with a list of all available commands and their syntax."

### Feature 2: Listing Files (45 seconds)

1. Send the message "LIST /ProjectX"
2. Show the response listing files in the ProjectX folder
3. Explain: "The LIST command allows users to view files and folders in a specific Google Drive directory. The response includes file types and sizes for easy reference."

### Feature 3: Moving Files (45 seconds)

1. Send the message "MOVE /ProjectX/document.pdf /Archive"
2. Show the response confirming the move operation
3. Verify by sending "LIST /Archive" and "LIST /ProjectX"
4. Explain: "The MOVE command transfers files between folders. The system confirms the operation and updates both source and destination folders."

### Feature 4: Deleting Files with Confirmation (45 seconds)

1. Send the message "DELETE /Archive/document.pdf"
2. Show the confirmation request response
3. Send "CONFIRM DELETE /Archive/document.pdf"
4. Show the deletion confirmation
5. Explain: "For safety, destructive operations like DELETE require explicit confirmation, preventing accidental data loss."

### Feature 5: Document Summarization (60 seconds)

1. Send the message "SUMMARY /ProjectX"
2. Show the response with AI-generated summaries of documents
3. Explain: "The SUMMARY command uses OpenAI's GPT-4o to generate concise bullet-point summaries of documents in the specified folder. This works for PDFs, Word documents, and text files."

### Behind the Scenes (45 seconds)

1. Show the n8n workflow interface briefly
2. Point out the audit log in Google Sheets
3. Explain: "Behind the scenes, n8n orchestrates the entire process. Each command is logged in a Google Sheet for audit purposes, and the workflow handles authentication, error handling, and user feedback."

### Conclusion (30 seconds)

"This WhatsApp-Driven Google Drive Assistant demonstrates how n8n can connect popular services to create powerful automation workflows. Users can access and manage their Google Drive content from anywhere using just WhatsApp, with the added power of AI for document summarization. The solution is easily extensible with new commands and features. Thank you for watching!"

## Tips for Recording

- Keep the pace steady but not rushed
- Show both the WhatsApp interface and the actual changes in Google Drive
- Highlight security features like the confirmation requirement
- If possible, show the workflow execution in n8n for one of the commands
- Make sure text in WhatsApp is clearly visible in the recording