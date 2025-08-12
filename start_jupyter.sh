#!/bin/bash

# Startup script for MCP Jupyter notebooks
# This script activates the virtual environment and starts Jupyter with proper setup

echo "Starting MCP Jupyter environment..."

# Activate the virtual environment
source .venv/bin/activate

# Check if .env file exists, if not, suggest creating one
if [ ! -f .env ]; then
    echo "⚠️  No .env file found!"
    echo "💡 Copy env.example to .env and add your API keys:"
    echo "   cp env.example .env"
    echo "   # Then edit .env with your actual API keys"
    echo ""
fi

# Set some default environment variables if not already set
export JUPYTER_CONFIG_DIR="${JUPYTER_CONFIG_DIR:-$(pwd)/.jupyter}"
export PYTHONPATH="${PYTHONPATH:-$(pwd)}"

# Create papers directory if it doesn't exist (needed for the MCP examples)
mkdir -p papers

echo "🚀 Starting Jupyter Lab..."
echo "📂 Working directory: $(pwd)"
echo "🐍 Python: $(which python)"
echo "📊 Jupyter: $(which jupyter)"

# Start Jupyter Lab
# You can add custom environment variables here:
# ANTHROPIC_API_KEY="your-key" CUSTOM_VAR="value" jupyter lab

jupyter lab --no-browser --ip=0.0.0.0 --port=8888

