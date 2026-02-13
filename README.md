# Codex Docker

OpenAI Codex CLI running in Docker, connecting directly to Azure OpenAI.

## Quick Start

```bash
cp .env.example .env
# Edit .env with your Azure OpenAI API key

docker compose build
docker compose up -d
docker exec -it codex-docker bash
codex "say hello"
```

## Configuration

Edit `codex-config/config.toml` to change model or endpoint:

```toml
model = "gpt-5-mini"                    # Your Azure deployment name
model_provider = "azure"

[model_providers.azure]
base_url = "https://YOUR_RESOURCE.openai.azure.com/openai/v1"
env_key = "AZURE_OPENAI_API_KEY"
wire_api = "responses"
```

If your deployment only supports Chat Completions:

```toml
wire_api = "chat"
query_params = { "api-version" = "2025-04-01-preview" }
```

## Files

| File | Purpose |
|------|---------|
| `Dockerfile` | Codex CLI image (Node 22 + git) |
| `docker-compose.yml` | Container orchestration |
| `codex-config/config.toml` | Codex configuration (Azure endpoint, model) |
| `.env` | Azure API key (not committed) |
| `workspace/` | Mounted working directory |

## Useful Commands

```bash
# Interactive session
codex

# One-shot command
codex "explain this codebase"

# Full auto mode
codex --full-auto "fix the bug in main.py"

# Use a different model
codex -m gpt-5-codex "refactor this function"
```
