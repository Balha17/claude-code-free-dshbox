# Claude Code Free on DSHBox / Android Tablet

Run Claude Code in a Debian terminal on an Android tablet (DSHBox) using free OpenRouter models. No credit card, no Anthropic subscription.

> Honest note: this is the real Claude Code CLI, but the model behind it is a free third-party model routed through OpenRouter (`openrouter/free`), not Anthropic Claude. Free models have rate limits and lower quality than paid Claude.

## Tested setup
- Redmi Pad Pro, DSHBox terminal
- Debian 13 (trixie), aarch64
- Node v24.19.0, npm 11.17.0
- Claude Code 2.1.358

## 1. Install Claude Code
```bash
npm install -g --allow-scripts=@anthropic-ai/claude-code @anthropic-ai/claude-code
claude --version
```
The `--allow-scripts` flag is needed because npm blocks the postinstall script by default in this environment.

## 2. Get a free OpenRouter key
1. Go to https://openrouter.ai/keys
2. Create a key (name it e.g. `claude code`, pick the longest expiration and the smallest credit limit).
3. Copy the key. Never commit it to git or share it in chat/screenshots.

## 3. Run
```bash
chmod +x claude-free.sh
./claude-free.sh
```
The script asks for your key (hidden input), points Claude Code at OpenRouter's Anthropic-compatible endpoint, and launches it on `openrouter/free`.

Or manually:
```bash
read -rsp "Paste OpenRouter key: " ORKEY; echo
export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
export ANTHROPIC_AUTH_TOKEN="$ORKEY"
export ANTHROPIC_API_KEY=""
export ANTHROPIC_MODEL="openrouter/free"
export ANTHROPIC_DEFAULT_HAIKU_MODEL="openrouter/free"
export ANTHROPIC_DEFAULT_SONNET_MODEL="openrouter/free"
export ANTHROPIC_DEFAULT_OPUS_MODEL="openrouter/free"
claude
```

## Troubleshooting
- `curl -fsSL https://claude.ai/install.sh | bash` failed here with `curl: (56) Recv failure`. The npm route above worked.
- `Model ... isn't recognized` warning is normal for non-Anthropic model names.
- `API Error: 400 This model is unavailable for free` means that specific `:free` model was retired. Use `openrouter/free` instead, which routes to an available free model.
- Free-tier rate limits apply (around 50 requests/day on a fresh OpenRouter account).

## Security
- No card needed. Avoid sites that ask for a card "for confirmation" to unlock free models.
- Keep your API key out of the repo. `.gitignore` covers `.env` files.
