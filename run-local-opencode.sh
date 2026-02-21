#!/bin/bash

# run-local-opencode.sh
# A script to run the OpenCode agent using a local LLM via an OpenAI-compatible endpoint.

# Default configurations
DEFAULT_MODEL="openai/local-model"
DEFAULT_BASE_URL="http://127.0.0.1:11434/v1" # Default corresponds to Ollama
DEFAULT_API_KEY="sk-local"

# Display help message
show_help() {
    echo "Usage: ./run-local-opencode.sh [OPTIONS] --prompt \"Your task here\""
    echo ""
    echo "Options:"
    echo "  --prompt <text>     The prompt/task to send to OpenCode (required)."
    echo "  --model <name>      The local model to use (default: $DEFAULT_MODEL)."
    echo "                      Note: It is recommended to use the 'openai/' prefix so OpenCode uses the correct adapter."
    echo "  --base-url <url>    The local OpenAI-compatible endpoint (default: $DEFAULT_BASE_URL)."
    echo "  --api-key <key>     The API key to use (default: $DEFAULT_API_KEY)."
    echo "  -h, --help          Show this help message."
    echo ""
    echo "Example using Ollama:"
    echo "  ./run-local-opencode.sh --model \"openai/llama3\" --prompt \"Create a simple snake game in Python.\""
    echo ""
    echo "Example using LM Studio:"
    echo "  ./run-local-opencode.sh --base-url \"http://127.0.0.1:1234/v1\" --prompt \"Refactor my app.js file.\""
}

# Parse command line arguments
PROMPT=""
MODEL=$DEFAULT_MODEL
BASE_URL=$DEFAULT_BASE_URL
API_KEY=$DEFAULT_API_KEY

while [[ "$#" -gt 0 ]]; do
    case $1 in
        --prompt) PROMPT="$2"; shift ;;
        --model) MODEL="$2"; shift ;;
        --base-url) BASE_URL="$2"; shift ;;
        --api-key) API_KEY="$2"; shift ;;
        -h|--help) show_help; exit 0 ;;
        *) echo "Unknown parameter passed: $1"; show_help; exit 1 ;;
    esac
    shift
done

if [ -z "$PROMPT" ]; then
    echo "Error: --prompt is required."
    echo ""
    show_help
    exit 1
fi

echo "=================================================="
echo "Starting OpenCode with local model configuration:"
echo "Endpoint: $BASE_URL"
echo "Model: $MODEL"
echo "=================================================="

# Export the variables so OpenCode uses them
export OPENAI_BASE_URL="$BASE_URL"
export OPENAI_API_KEY="$API_KEY"

# Execute OpenCode
# Wait to start it normally
opencode -m "$MODEL" --prompt "$PROMPT"
