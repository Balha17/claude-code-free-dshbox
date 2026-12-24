#!/usr/bin/env bash
set -e
if [ -z "$OPENROUTER_API_KEY" ]; then
  read -rsp "Paste OpenRouter key: " OPENROUTER_API_KEY; echo
fi
export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
export ANTHROPIC_AUTH_TOKEN="$OPENROUTER_API_KEY"
export ANTHROPIC_API_KEY=""
export ANTHROPIC_MODEL="${ANTHROPIC_MODEL:-openrouter/free}"
export ANTHROPIC_DEFAULT_HAIKU_MODEL="$ANTHROPIC_MODEL"
export ANTHROPIC_DEFAULT_SONNET_MODEL="$ANTHROPIC_MODEL"
export ANTHROPIC_DEFAULT_OPUS_MODEL="$ANTHROPIC_MODEL"
exec claude "$@"
