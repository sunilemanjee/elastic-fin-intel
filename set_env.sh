#!/bin/bash

# Create Python virtual environment if it doesn't exist
VENV_DIR="venv"

if [ ! -d "$VENV_DIR" ]; then
    echo "Creating Python virtual environment..."
    python3 -m venv $VENV_DIR
    echo "Virtual environment created!"
else
    echo "Virtual environment already exists."
fi

# Activate virtual environment
echo "Activating virtual environment..."
source $VENV_DIR/bin/activate

# Install dependencies if requirements.txt exists
if [ -f "requirements.txt" ]; then
    echo "Installing dependencies from requirements.txt..."
    pip install -r requirements.txt
fi

if [ -f "backend/requirements.txt" ]; then
    echo "Installing dependencies from backend/requirements.txt..."
    pip install -r backend/requirements.txt
fi

# Load environment variables from variables.env
if [ -f "variables.env" ]; then
    echo "Loading environment variables from variables.env..."
    set -a  # automatically export all variables
    source variables.env
    set +a  # disable automatic export
    echo "✓ Environment variables loaded successfully!"
else
    echo "⚠ Warning: variables.env file not found!"
    echo "  Please copy variables.env.example to variables.env and configure it."
    exit 1
fi

echo ""
echo "Environment Configuration:"
echo "  ELASTICSEARCH_URL: ${ELASTICSEARCH_URL}"
echo "  ELASTICSEARCH_API_KEY: ${ELASTICSEARCH_API_KEY:0:20}..."
echo "  ES_ENDPOINT_URL: ${ES_ENDPOINT_URL}"
echo "  ES_API_KEY: ${ES_API_KEY:0:20}..."
echo "  GEMINI_API_KEY: ${GEMINI_API_KEY:0:20}..."
echo ""
echo "Virtual environment is now active. To deactivate, run: deactivate"

