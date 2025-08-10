#!/bin/bash

# Helper script to set up OpenAI API for document summarization

echo "WhatsApp-Driven Google Drive Assistant - OpenAI Setup Helper"
echo "======================================================="
echo ""
echo "This script will guide you through setting up the OpenAI API for document summarization."
echo ""

# Check if OpenAI CLI is installed (optional)
HAS_OPENAI_CLI=false
if command -v openai &> /dev/null; then
    HAS_OPENAI_CLI=true
fi

# Get OpenAI API key
echo "Please sign up for an OpenAI account at https://platform.openai.com if you haven't already."
echo "Then navigate to https://platform.openai.com/api-keys to create an API key."
echo ""
read -p "Enter your OpenAI API key: " API_KEY

# Verify API key if OpenAI CLI is installed
if [ "$HAS_OPENAI_CLI" = true ]; then
    echo ""
    echo "Verifying OpenAI API key..."
    export OPENAI_API_KEY=$API_KEY
    RESPONSE=$(openai api models.list 2>&1)
    
    if [[ $RESPONSE == *"error"* ]]; then
        echo "❌ Invalid OpenAI API key. Please check and try again."
        exit 1
    else
        echo "✅ OpenAI API key verified successfully!"
    fi
else
    # Verify using curl
    echo ""
    echo "Verifying OpenAI API key..."
    RESPONSE=$(curl -s -X GET "https://api.openai.com/v1/models" \
        -H "Authorization: Bearer $API_KEY")
    
    if [[ $RESPONSE == *"error"* ]]; then
        echo "❌ Invalid OpenAI API key. Please check and try again."
        exit 1
    else
        echo "✅ OpenAI API key verified successfully!"
    fi
fi

# Check if GPT-4o is available
echo ""
echo "Checking if GPT-4o is available for your account..."
if [ "$HAS_OPENAI_CLI" = true ]; then
    MODELS=$(openai api models.list)
    if [[ $MODELS == *"gpt-4o"* ]]; then
        echo "✅ GPT-4o is available for your account!"
        MODEL="gpt-4o"
    else
        echo "⚠️ GPT-4o may not be available for your account."
        echo "The workflow will use the best available model."
        if [[ $MODELS == *"gpt-4"* ]]; then
            echo "✅ GPT-4 is available as an alternative."
            MODEL="gpt-4"
        else
            echo "✅ Using GPT-3.5-turbo as a fallback option."
            MODEL="gpt-3.5-turbo"
        fi
    fi
else
    # Check using curl
    MODELS=$(curl -s -X GET "https://api.openai.com/v1/models" \
        -H "Authorization: Bearer $API_KEY")
    
    if [[ $MODELS == *"gpt-4o"* ]]; then
        echo "✅ GPT-4o is available for your account!"
        MODEL="gpt-4o"
    else
        echo "⚠️ GPT-4o may not be available for your account."
        echo "The workflow will use the best available model."
        if [[ $MODELS == *"gpt-4"* ]]; then
            echo "✅ GPT-4 is available as an alternative."
            MODEL="gpt-4"
        else
            echo "✅ Using GPT-3.5-turbo as a fallback option."
            MODEL="gpt-3.5-turbo"
        fi
    fi
fi

# Save API key to .env file
echo ""
echo "Updating .env file with OpenAI credentials..."

# Check if .env file exists
if [ -f ".env" ]; then
    # Update existing .env file
    sed -i "s/OPENAI_API_KEY=.*/OPENAI_API_KEY=$API_KEY/" .env
    echo "OPENAI_MODEL=$MODEL" >> .env
else
    # Create new .env file
    cat > .env << EOL
# OpenAI credentials
OPENAI_API_KEY=$API_KEY
OPENAI_MODEL=$MODEL

# Add other environment variables here
EOL
fi

# Update workflow.json with the correct model
echo ""
echo "Updating workflow.json with the correct model..."
if [ -f "workflow.json" ]; then
    sed -i "s/\"model\": \"gpt-4o\"/\"model\": \"$MODEL\"/g" workflow.json
    echo "✅ workflow.json updated with model: $MODEL"
else
    echo "⚠️ workflow.json not found. Please update the model manually."
fi

echo ""
echo "Setup complete! Your OpenAI API is now configured for document summarization."
echo ""
echo "Next steps:"
echo "1. Make sure your n8n instance is running"
echo "2. Import the workflow.json file into n8n"
echo "3. Configure the OpenAI credentials in n8n"
echo ""
echo "Thank you for using the WhatsApp Drive Assistant setup helper!"