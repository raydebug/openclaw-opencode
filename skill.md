---
name: opencode-local-model
description: A skill to enable OpenCode to run autonomously using local language models via an OpenAI-compatible API (like Ollama or LM Studio).
---

# OpenCode Local Model Skill

This skill allows you to control the OpenCode agent using local language models (such as those hosted by Ollama, vLLM, or LM Studio). OpenCode is a powerful autonomous coding assistant, and this skill configures it to run locally without relying on external cloud APIs.

## Requirements

1. **OpenCode**: Ensure `opencode-ai` is installed globally (`npm install -g opencode-ai` or `npm install -g -y opencode-ai`).
2. **Local AI Provider**: You must have a local LLM server running that provides an OpenAI-compatible endpoint.
   - For **Ollama**, it usually runs at `http://127.0.0.1:11434/v1`.
   - For **LM Studio**, it usually runs at `http://127.0.0.1:1234/v1`.

## Instructions

To use OpenCode with a local model, you need to configure the `OPENAI_BASE_URL` environment variable and pass a dummy API key if the local provider requires one. Then, invoke `opencode` with the specific model name.

You can use the provided bash script `run-local-opencode.sh` to simplify this process.

### Using the helper script

The helper script `run-local-opencode.sh` automates the environment setup.

```bash
./run-local-opencode.sh --model "ollama/llama3" --prompt "Create a simple Python script to fetch the current weather."
```

If you don't provide a `--model`, it defaults to `openai/local-model`.
If you don't provide a `--base-url`, it defaults to Ollama's default endpoint (`http://127.0.0.1:11434/v1`).

### Running manually

If you prefer to run OpenCode manually or need more complex arguments, follow these steps:

1. **Set the Base URL**: Route the OpenAI API calls to your local server.
   ```bash
   export OPENAI_BASE_URL="http://127.0.0.1:11434/v1"
   ```

2. **Set a Dummy API Key**: Most local providers require an API key to be set, even if it's ignored.
   ```bash
   export OPENAI_API_KEY="sk-local"
   ```

3. **Run OpenCode**: Use the `-m` flag to specify the model. The exact format depends on what your local provider expects, but often you must prefix it with `openai/` so OpenCode uses the OpenAI adapter (which we redirected).
   ```bash
   opencode -m openai/llama3 --prompt "Write a hello world program in Rust."
   ```

## Example Commands

- **Ollama**:
  ```bash
  OPENAI_BASE_URL=http://localhost:11434/v1 OPENAI_API_KEY=sk-local opencode -m openai/llama3 --prompt "Explain quantum computing."
  ```

- **LM Studio**:
  ```bash
  OPENAI_BASE_URL=http://localhost:1234/v1 OPENAI_API_KEY=sk-local opencode -m openai/local-model --prompt "Refactor this code."
  ```
