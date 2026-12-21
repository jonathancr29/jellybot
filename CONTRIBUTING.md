# Contributing to JellyBot

Thanks for your interest in exploring or improving **JellyBot**!

This repository is shared as an open-source reference and modular n8n template under **GPLv3** so anyone running Jellyfin + Seerr + Radarr/Sonarr can study, adapt, or extend it.

## Ideas & Areas Where Contributions Are Welcome
- **Internationalization (i18n):** English / multi-language UI strings and AI prompts.
- **PostgreSQL Migration:** Replacing n8n Data Tables with indexed PostgreSQL tables for 200–2,000+ users.
- **Telegram Mini App:** Native Web App UI for browsing, login (masked password input), and request tracking.
- **Jellyfin `ItemDeleted` Webhook:** Real-time catalog reconciliation complementing the hourly sync cron.
- **Additional AI Providers:** Alternative model presets (OpenAI, Claude, Ollama/local LLMs).

## Guidelines Before Opening a Pull Request
1. **Never commit secrets or private data:** Run `scripts/sanitize-workflows.ps1` with your local config (`*.local.json`, gitignored) and confirm no domains, LAN IPs, Telegram chat IDs, API keys, or real usernames appear in your diff.
2. **Keep workflows valid JSON:** Validate exported workflows in n8n before opening a PR.
3. **Document schema or command changes:** Update `docs/DATABASE_SCHEMA.md` and both `README.md` and `README.es.md` if you add commands or Data Table columns.
4. **License compatibility:** All contributions are submitted under the repository's **GNU GPLv3** license.
