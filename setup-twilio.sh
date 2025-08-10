#!/bin/bash

# Helper script to set up Twilio WhatsApp Sandbox

echo "WhatsApp-Driven Google Drive Assistant - Twilio Setup Helper"
echo "======================================================"
echo ""
echo "This script will guide you through setting up the Twilio WhatsApp Sandbox."
echo ""

# Check if curl is installed
if ! command -v curl &> /dev/null; then
    echo "curl is not installed. Please install it and run this script again."
    exit 1
fi

# Get Twilio credentials
echo "Please sign up for a Twilio account at https://www.twilio.com if you haven't already."
echo "Then navigate to the Twilio Console to get your Account SID and Auth Token."
echo ""
read -p "Enter your Twilio Account SID: " ACCOUNT_SID
read -p "Enter your Twilio Auth Token: " AUTH_TOKEN

# Check if credentials are valid
echo ""
echo "Verifying Twilio credentials..."
RESPONSE=$(curl -s -X GET "https://api.twilio.com/2010-04-01/Accounts/$ACCOUNT_SID.json" \
    -u "$ACCOUNT_SID:$AUTH_TOKEN")

if [[ $RESPONSE == *""sid""* ]]; then
    echo "✅ Twilio credentials verified successfully!"
else
    echo "❌ Invalid Twilio credentials. Please check and try again."
    exit 1
fi

# Set up WhatsApp Sandbox
echo ""
echo "Setting up WhatsApp Sandbox..."
echo "Please follow these steps:"
echo ""
echo "1. Go to https://www.twilio.com/console/sms/whatsapp/sandbox"
echo "2. Note the WhatsApp Sandbox number provided by Twilio"
echo "3. Send the join code to that number from your WhatsApp"
echo ""
read -p "Enter your WhatsApp Sandbox number (e.g., +14155238886): " WHATSAPP_NUMBER
read -p "Enter the join code (e.g., join-example): " JOIN_CODE

# Set up webhook
echo ""
echo "Setting up webhook for incoming messages..."
read -p "Enter your n8n webhook URL (e.g., https://your-domain.com:5678/webhook/whatsapp-webhook): " WEBHOOK_URL

echo ""
echo "Configuring WhatsApp Sandbox webhook..."
RESPONSE=$(curl -s -X POST "https://api.twilio.com/2010-04-01/Accounts/$ACCOUNT_SID/WhatsApp/Sandbox.json" \
    -u "$ACCOUNT_SID:$AUTH_TOKEN" \
    --data-urlencode "InboundUrl=$WEBHOOK_URL")

if [[ $RESPONSE == *""inbound_url""* ]]; then
    echo "✅ WhatsApp Sandbox webhook configured successfully!"
else
    echo "❌ Failed to configure WhatsApp Sandbox webhook. Please check your URL and try again."
    echo "You can also configure it manually in the Twilio Console."
fi

# Save credentials to .env file
echo ""
echo "Updating .env file with Twilio credentials..."

# Check if .env file exists
if [ -f ".env" ]; then
    # Update existing .env file
    sed -i "s/TWILIO_ACCOUNT_SID=.*/TWILIO_ACCOUNT_SID=$ACCOUNT_SID/" .env
    sed -i "s/TWILIO_AUTH_TOKEN=.*/TWILIO_AUTH_TOKEN=$AUTH_TOKEN/" .env
    echo "TWILIO_WHATSAPP_NUMBER=$WHATSAPP_NUMBER" >> .env
    echo "TWILIO_JOIN_CODE=$JOIN_CODE" >> .env
else
    # Create new .env file
    cat > .env << EOL
# Twilio credentials
TWILIO_ACCOUNT_SID=$ACCOUNT_SID
TWILIO_AUTH_TOKEN=$AUTH_TOKEN
TWILIO_WHATSAPP_NUMBER=$WHATSAPP_NUMBER
TWILIO_JOIN_CODE=$JOIN_CODE

# Add other environment variables here
EOL
fi

echo ""
echo "Setup complete! Your Twilio WhatsApp Sandbox is now configured."
echo ""
echo "To test it, send a message to $WHATSAPP_NUMBER from your WhatsApp:"
echo "HELP"
echo ""
echo "You should receive a response with the available commands."
echo ""
echo "Next steps:"
echo "1. Make sure your n8n instance is running"
echo "2. Import the workflow.json file into n8n"
echo "3. Configure the Twilio credentials in n8n"
echo ""
echo "Thank you for using the WhatsApp Drive Assistant setup helper!"