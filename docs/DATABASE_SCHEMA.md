# JellyBot · n8n Data Tables Schema

Create these **6 Data Tables** in your n8n instance before importing the workflows.
*(n8n automatically manages `id`, `createdAt`, and `updatedAt` on every table — do not create them manually.)*

---

## 1. `jellybot_users` (23 columns)

Stores Telegram user identity, access control, Jellyfin/Seerr links, AI query balance, preferences, ReciCard tier, and temporary guided-step state (never passwords).

| Column | Type | Purpose |
|---|---|---|
| `chatId` | `string` | Telegram chat ID (logical primary key) |
| `userName` | `string` | Telegram display name / username |
| `isAllowed` | `boolean` | Whether user is approved to access the bot |
| `accessStatus` | `string` | `approved`, `pending`, or `rejected` |
| `isUnlimited` | `boolean` | Bypass daily AI query quota (admin/VIP) |
| `jellyfinUserId` | `string` | Linked Jellyfin user UUID |
| `jellyfinUserName` | `string` | Linked Jellyfin username |
| `seerrUserId` | `string` | Linked Seerr numeric user ID (stored as string) |
| `seerrDisplayName` | `string` | Seerr display name |
| `queryBalance` | `number` | Current accumulated AI queries (`0..10`) |
| `queriesToday` | `number` | Queries used in current window |
| `windowStart` | `string` | ISO timestamp of last AI query window |
| `preferences` | `string` | User's saved genre/title tastes (max ~200 chars) |
| `watchProfile` | `string` | Nightly summary of Jellyfin watch history |
| `watchProfileUpdatedAt` | `string` | ISO timestamp of last watch-profile sync |
| `recentHistory` | `string` | Rolling summary of recent conversation turns |
| `lastInteractionAt` | `string` | ISO timestamp of last user message |
| `recyclePoints` | `number` | Recycling points (`0..10`) |
| `rewardTier` | `number` | `0` (Base), `1` (Plata), `2` (Oro) |
| `loginStep` | `string` | Ephemeral `"user\|<epochMs>"`, `"pass\|<epochMs>"`, or `"report\|<epochMs>"` (10-min TTL) |
| `pendingLoginUser` | `string` | Ephemeral username during 2-step login (cleared immediately) |
| `lastTriviaDate` | `string` | `YYYY-MM-DD` local date of last trivia sent |
| `timezone` | `string` | Optional IANA timezone (default `America/Mexico_City`) |

---

## 2. `jellybot_requests` (16 columns)

Tracks the lifecycle of movie and TV season requests, episode notifications, expiration dates, protection flags, and recycling state.

| Column | Type | Purpose |
|---|---|---|
| `chatId` | `string` | Requester's Telegram chat ID |
| `userName` | `string` | Requester's name |
| `mediaType` | `string` | `movie` or `tv` |
| `tmdbId` | `string` | TMDB numeric ID |
| `title` | `string` | Localized title |
| `year` | `string` | Release year |
| `status` | `string` | `pending_approval`, `pending`, `approved`, `tracking`, `available`, `declined`, `expired`, `recycled`, `removed` |
| `seerrRequestId` | `string` | Seerr request ID |
| `seerrUserId` | `string` | Seerr user ID |
| `season` | `string` | Season number for TV requests (`""` for movies) |
| `lastNotifiedEpisode` | `number` | Highest aired episode number already notified |
| `expiresAt` | `string` | ISO expiration timestamp for guest requests (`+3d` movie / `+7d` TV) |
| `keepForever` | `boolean` | If `true`, protected from auto-expiration and recycling prompts |
| `reminderSent` | `boolean` | Whether the 24h expiration warning was sent |
| `watchedPromptSent` | `boolean` | Whether the post-watch recycling prompt was sent |
| `recycledByUser` | `boolean` | Whether the guest recycled the request early |

---

## 3. `jellybot_reports` (6 columns)

User-to-admin issue/support tickets (`/msg` for guests & `/reply` for admin).

| Column | Type | Purpose |
|---|---|---|
| `chatId` | `string` | Reporter's Telegram chat ID |
| `userName` | `string` | Reporter's Telegram name |
| `jellyfinUserName` | `string` | Reporter's Jellyfin username |
| `message` | `string` | Issue description |
| `status` | `string` | `open` or `resolved` |
| `adminReply` | `string` | Admin response text |

---

## 4. `jellybot_daily_trivia` (2 columns)

Daily verified cinema/TV trivia cache.

| Column | Type | Purpose |
|---|---|---|
| `date` | `string` | `YYYY-MM-DD` |
| `factText` | `string` | Telegram-ready HTML trivia message |

---

## 5. `jellybot_operations` (5 columns)

Cooperative lock and idempotency checkpoints for safe media deletion (`Delete Media From Arr And Seerr`).

| Column | Type | Purpose |
|---|---|---|
| `scope` | `string` | `maintenance`, `radarr`, `sonarr`, `seerr` |
| `rowKey` | `string` | Operation target key / lock key |
| `state` | `string` | `locked`, `verified`, `idle`, etc. |
| `owner` | `string` | n8n `$execution.id` owning the lock/checkpoint |
| `details` | `string` | Optional metadata / status notes |

---

## 6. `jellybot_reminders` (9 columns)

Scheduled request reminders (`/alarmas` and `⏰ Para después` button), checked daily at 10:00 AM by `Process Scheduled Media Reminders v2.1`.

| Column | Type | Purpose |
|---|---|---|
| `chatId` | `string` | User's Telegram chat ID |
| `userName` | `string` | User's display name |
| `mediaType` | `string` | `movie` or `tv` |
| `tmdbId` | `string` | TMDB numeric ID |
| `title` | `string` | Localized title |
| `year` | `string` | Release year |
| `season` | `number` | Season number for TV reminders (`0` for movies) |
| `remindAt` | `string` | ISO date (`YYYY-MM-DD`) when the reminder fires at 10:00 AM |
| `status` | `string` | `pending`, `sent`, or `canceled` |
