<div align="center">
  <img src="assets/jellybot-banner.png" alt="JellyBot Banner" width="560" />

  <h1>JellyBot · Self-Hosted AI Media Assistant for Telegram & n8n</h1>

  <p>
    <strong>🇺🇸 English</strong> · <a href="README.es.md">🇪🇸 Español</a>
  </p>

  <p>
    A modular, privacy-first Telegram assistant built on <strong>n8n</strong> that connects
    <strong>Google Gemini</strong>, <strong>Jellyfin</strong>, <strong>Seerr (Jellyseerr/Overseerr)</strong>,
    <strong>Radarr</strong>, <strong>Sonarr</strong>, <strong>Prowlarr</strong>, <strong>qBittorrent</strong>,
    and <strong>TMDB</strong>.
  </p>

  <p>
    <a href="https://jonathancr29.github.io/jellybot/"><img src="https://img.shields.io/badge/🚀%20Live%20Demo-Try%20Interactive%20Simulator-8B5CF6?style=for-the-badge" alt="Try Interactive Demo" /></a>
  </p>

  <p>
    <img src="https://img.shields.io/badge/n8n-22%20Modular%20Workflows-EA4B71?style=flat-square" alt="n8n" />
    <img src="https://img.shields.io/badge/Telegram-Bot%20API-26A5E4?style=flat-square" alt="Telegram" />
    <img src="https://img.shields.io/badge/AI-Gemini%20Flash%20Lite-4285F4?style=flat-square" alt="Gemini" />
    <img src="https://img.shields.io/badge/License-GPLv3-blue?style=flat-square" alt="License: GPLv3" />
  </p>
</div>

---

> **Disclaimer:** JellyBot is an independent, community-built automation project. It is **not** affiliated with or endorsed by Jellyfin, Seerr, Radarr, Sonarr, Prowlarr, qBittorrent, TMDB, Telegram, or n8n. It does not host or distribute media content — it only automates your own self-hosted media stack.

---

## Why JellyBot?

Managing a private home media server for family and friends usually means sharing multiple web apps, answering *"is this movie on the server?"* messages, approving requests, and manually cleaning up disk space.

**JellyBot** brings the entire experience into a single Telegram chat — while keeping AI token usage minimal by routing quick commands through deterministic zero-token flows and using an LLM only for natural-language discovery, plot searches, and personalized recommendations.

---

## Preview & Interactive Demo

> **[🚀 Launch the Interactive Browser Demo](https://jonathancr29.github.io/jellybot/)** — click through 2-step guided login, AI movie/TV search, live `/requests`, recycling tier upgrades (`🌱 Base → 🥈 Silver`), and Guest vs Admin views right in your browser (mock data, zero setup).

<table>
  <tr>
    <td align="center" width="50%">
      <img src="assets/preview-search.png" alt="AI Search and One-Tap Request" width="320" /><br />
      <strong>AI Search &amp; One-Tap Request</strong><br />
      <sub>Poster card, synopsis, trailer link &amp; availability check</sub>
    </td>
    <td align="center" width="50%">
      <img src="assets/preview-requests.png" alt="Live Requests Queue and ETA" width="320" /><br />
      <strong>Live Download Tracking (<code>/requests</code>)</strong><br />
      <sub>Real % + ETA from Radarr/Sonarr/qBittorrent &amp; expiry dates</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <img src="assets/preview-recycle.png" alt="Tiered Recycling Program" width="320" /><br />
      <strong>Recycling Rewards (<code>/reciclaje</code>)</strong><br />
      <sub>Post-watch cleanup prompts &amp; automatic Seerr quota upgrades</sub>
    </td>
    <td align="center" width="50%">
      <img src="assets/preview-status.png" alt="Server Health and User Profile" width="320" /><br />
      <strong>Server Health &amp; Profiles (<code>/status</code> · <code>/perfil</code>)</strong><br />
      <sub>6-service admin health check &amp; user quotas/watch tastes</sub>
    </td>
  </tr>
</table>

---

## Key Features

- **Natural-Language Discovery (AI Agent):** Search by vague plot (*"that movie about a robot cleaning up trash"*), ask about franchises, browse cinema releases (`/cartelera`), or get personalized recommendations (`/recomendar`) backed by real live tool calls (Jellyfin + TMDB — never hallucinated).
- **2-Step Guided Telegram Login (`ForceReply`):** Non-technical users tap **`🔐 Iniciar sesión con Jellyfin`**, enter their username, then their password. The password message is deleted immediately, never stored in any table, and authenticated via a zero-log sub-workflow.
- **One-Tap Requests & Season Picker:** Rich poster cards with synopses, YouTube trailer links, availability status, single-season selectors for TV shows, and admin approval buttons (`✅ Approve` / `❌ Reject`) that avoid API-key auto-approval bugs.
- **Live Download Tracking (`/requests`):** Real-time progress `%` and ETA from qBittorrent via Radarr/Sonarr, plus distinction between *in theaters*, *upcoming release*, *downloading*, *importing*, and *available*.
- **Automatic Guest Expiration & Tiered Recycling Program (`/reciclaje`):**
  - Guest requests expire automatically (**3 days** for movies, **7 days** for TV seasons) with a 24h warning and a **`📌 Conservar`** button for admins.
  - Once a guest finishes watching a movie or fully-aired season in Jellyfin (`>= 10 min` ago), JellyBot offers to free disk space early in exchange for points:
    - 🎬 Movie recycled: **`+1 pt`** · 📺 TV season recycled: **`+2 pts`** · ⏳ Expired without recycling: **`-1 pt`**
    - **🌱 Base (`0–4 pts`):** `1 movie / 7d` · `1 season / 7d`
    - **🥈 Plata (`5–9 pts`):** `2 movies / 7d` · `1 season / 7d`
    - **🥇 Oro (`10 pts`):** `3 movies / 7d` · `2 seasons / 10d`
  - Quotas update automatically in Seerr (while protecting admin-set unlimited or higher custom quotas).
- **Safe Shared-Media Deletion:** Before deleting files on expiry or recycling, `Delete Media From Arr And Seerr` checks whether another active guest requested the same title/season — if shared, files stay intact while the user's request closes cleanly.
- **Daily Cinema Trivia & Watch Profiles:** Nightly watch-history summaries improve recommendations, and verified daily film/TV trivia from Wikipedia *On This Day* adds personality once per day during daytime hours.
- **Admin Toolkit inside Telegram:** `/status` (live health of Jellyfin, Seerr, Radarr, Sonarr, Prowlarr, qBittorrent), `/usuarios`, `/perfil <user>`, `/requests todos`, `/sync`, `/anuncio`, `/ofrecerreciclaje`, `/asignar`, `/cuotaseerr` (`/movcuota`, `/tvcuota`), `/resetcuota`, `/resetseerr`, `/responder`, and centralized error alerts (`Notify Workflow Error`).

---

## Architecture Overview

JellyBot v2.1 consists of **22 modular n8n workflows** (`506` nodes total) backed by **5 n8n Data Tables**:

```mermaid
flowchart LR
    subgraph Users["Telegram Clients"]
        TG_G["Guests & Family"]
        TG_A["Admin"]
    end

    subgraph N8N["n8n Self-Hosted (22 Modular Workflows)"]
        ORCH["JellyBot v2.1\nOrchestrator & 18-Route Button Router"]
        FAST["0-Token Commands\n/start, /login, /requests, /reciclaje, /perfil, /status"]
        ADMIN["Handle Admin Commands v2.1\n9 Admin Routes"]
        AGENT["Gemini AI Agent\nNatural-Language Discovery & Recommendations"]
        HOOKS["Webhooks (X-Webhook-Secret)\nJellyfin Item Added & Seerr Events"]
        CRONS["5 Scheduled Crons\nWatched Cleanup, Expiry, Sync, Profiles, Trivia"]
        DB[("5 n8n Data Tables\nusers · requests · reports · trivia · ops")]
    end

    subgraph External["AI & Metadata"]
        GEMINI["Google Gemini"]
        TMDB["TMDB API"]
        WIKI["Wikipedia On This Day"]
    end

    subgraph Media["Self-Hosted Media Stack"]
        JF["Jellyfin"]
        SEERR["Seerr (Jellyseerr/Overseerr)"]
        ARR["Radarr & Sonarr"]
        QBIT["Prowlarr & qBittorrent"]
    end

    TG_G <--> ORCH
    TG_A <--> ORCH
    ORCH --> FAST
    ORCH --> ADMIN
    ORCH --> AGENT
    ORCH <--> DB
    FAST <--> DB
    ADMIN <--> DB
    HOOKS --> DB
    CRONS <--> DB

    AGENT <--> GEMINI
    AGENT <--> TMDB
    AGENT <--> JF
    CRONS --> WIKI

    FAST <--> SEERR
    FAST <--> ARR
    FAST <--> QBIT
    ADMIN <--> SEERR
    ADMIN <--> ARR
    JF -->|"Webhook Events"| HOOKS
    SEERR -->|"Webhook Events"| HOOKS
    CRONS <--> JF
    CRONS <--> ARR
    CRONS <--> SEERR
```

| Category | Workflows | Purpose |
|---|---|---|
| **Orchestrator** | `JellyBot v2.1` | Telegram trigger, access gate, 2-step `ForceReply` login, quick commands (0 AI tokens), Gemini AI Agent, and 18-route inline button router. |
| **Admin Sub-workflow** | `Handle Admin Commands v2.1` | Admin-only 9-route command hub (`/usuarios`, `/asignar`, `/cuotaseerr`, `/responder`, `/resetseerr`, `/sync`, `/resetcuota`, `/anuncio`, `/ofrecerreciclaje`). |
| **AI Tools (3)** | `Query Jellyfin Library`, `Search TMDB and Check Jellyfin`, `Get Jellyfin User Progress` | Live read-only sub-workflows invoked by the Gemini agent. |
| **Requests & Rewards (5)** | `Authenticate Seerr User`, `Get Seerr User Quota`, `Create Seerr Media Request`, `Reset Seerr User Requests`, `Apply Reward Tier Update` | Seerr authentication, quota reads/writes, tier upgrades/demotions, and request creation. |
| **Live Views & Health (2)** | `Format Requests Status View`, `Check Media Server Status` | Live Radarr/Sonarr download ETA and multi-service server health checks. |
| **Webhooks (2)** | `Notify Seerr Events via Telegram`, `Notify Jellyfin Item Added via Telegram` | Header-authenticated (`X-Webhook-Secret`) real-time notifications + episode tracking + guest expiry. |
| **Scheduled Crons (5)** | `Check Watched Guest Requests`, `Clean Up Expired Guest Requests`, `Sync Requests With Jellyfin And Arr`, `Sync Jellyfin Watch Profiles`, `Generate Daily Cinema Trivia` | Automated recycling prompts, expiration cleanup with `-1 pt` decay, manual-deletion reconciliation, watch profiles, and daily trivia. |
| **Shared Services (3)** | `Delete Media From Arr And Seerr`, `Send Daily Cinema Trivia If Due`, `Notify Workflow Error` | Safe concurrency-locked deletion, trivia delivery guard, and centralized admin error alerting. |

---

## Quick Setup Guide

> **Note:** This repository is shared as an open reference architecture and working template. Because n8n assigns unique IDs to credentials, Data Tables, and workflows per instance, you will relink them once during import.

### 1. Prerequisites
- **n8n** (self-hosted, v2.x with Data Tables enabled)
- **Telegram Bot** created via [@BotFather](https://t.me/BotFather)
- **Google Gemini API Key** (tested with `gemini-3.5-flash-lite` + `gemini-3.1-flash-lite` JSON fixer)
- **TMDB Read Access Token** (Bearer)
- **Self-hosted media stack:** Jellyfin, Seerr (Jellyseerr/Overseerr), Radarr, Sonarr (optional: Prowlarr, qBittorrent)

### 2. Create Credentials in n8n
Create these credentials in n8n (no secrets are stored inside workflow JSONs):
1. `Telegram account` (`telegramApi`)
2. `Jellyfin Search` (`httpHeaderAuth` — header `X-Emby-Token`)
3. `Seer API Key` (`httpHeaderAuth` — header `X-Api-Key`)
4. `Radarr API Key` (`httpHeaderAuth` — header `X-Api-Key`)
5. `Sonarr API Key` (`httpHeaderAuth` — header `X-Api-Key`)
6. `TMDB Read Access Token` (`httpBearerAuth`)
7. `Google Gemini(PaLM) Api account` (`googlePalmApi`)
8. `JellyBot Webhook Secret` (`httpHeaderAuth` — header `X-Webhook-Secret`)

### 3. Create the 5 Data Tables
Follow [docs/DATABASE_SCHEMA.md](docs/DATABASE_SCHEMA.md) to create `jellybot_users`, `jellybot_requests`, `jellybot_reports`, `jellybot_daily_trivia`, and `jellybot_operations`.

### 4. Import & Configure Workflows
1. Import all 22 JSON files from `workflows/` into a dedicated folder in n8n.
2. Replace placeholders in workflow nodes/expressions:
   - `YOUR_ADMIN_TELEGRAM_CHAT_ID` → your Telegram numeric chat ID
   - `http://YOUR_JELLYFIN_HOST:8096`, `http://YOUR_SEERR_HOST:5055`, `http://YOUR_RADARR_HOST:7878`, `http://YOUR_SONARR_HOST:8989`, `http://YOUR_PROWLARR_HOST:9696`, `http://YOUR_QBITTORRENT_HOST:8080`
   - `https://jellyfin.example.com` and `https://n8n.example.com`
3. Re-bind your n8n credentials, Data Table IDs, and sub-workflow references (`Execute Workflow` nodes + `errorWorkflow` pointing to `Notify Workflow Error v2.1`, leaving `Authenticate Seerr User v2.1` without an error workflow for password privacy).
4. Configure webhooks in **Jellyfin** (`Item Added` → `/webhook/jellybot-jellyfin`) and **Seerr** (`MEDIA_PENDING`, `MEDIA_DECLINED`, `MEDIA_AVAILABLE` → `/webhook/jellybot-seerr`) with the `X-Webhook-Secret` header.
5. Publish all sub-workflows first, then `JellyBot v2.1` last.

---

## Scalability Roadmap (1,000–2,000 Users)

JellyBot v2.1 runs smoothly on n8n Data Tables for private homelabs (1–25 users). For larger communities (target **1,000 users**, headroom up to **2,000**), the planned evolution is:
1. **25–200 users:** Paginate `/usuarios` & `/requests todos`, replace `returnAll: true` reads with filtered queries, sync watch profiles only for recently active users, and archive old terminal rows.
2. **200–2,000 users:** Migrate the 5 tables to **PostgreSQL** with real indexes & advisory locks, enable **n8n Queue Mode (Redis + 2–4 workers)**, cache Radarr/Sonarr queues & Jellyfin library metadata, move Gemini to a paid quota tier, and apply Telegram broadcast throttling.

---

## Sanitizing Your Own Exports

If you fork and maintain your own instance, use [`scripts/sanitize-workflows.ps1`](scripts/sanitize-workflows.ps1) with a private copy of [`scripts/sanitize.example.json`](scripts/sanitize.example.json) (gitignored via `*.local.json`) to strip domains, LAN IPs, chat IDs, and instance IDs before pushing updates.

---

## Contributing & License

Ideas, forks, translations (e.g. English UI localization), and improvements are welcome! See [CONTRIBUTING.md](CONTRIBUTING.md).

Licensed under the **GNU General Public License v3.0 (GPL-3.0)** — Copyright © 2026 **[@jonathancr29](https://github.com/jonathancr29)**.
