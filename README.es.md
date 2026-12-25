<div align="center">
  <img src="assets/jellybot-banner.png" alt="Banner de JellyBot" width="560" />

  <h1>JellyBot · Asistente Cinéfilo con IA para Telegram, Jellyfin y n8n</h1>

  <p>
    <a href="README.md">🇺🇸 English</a> · <strong>🇪🇸 Español</strong>
  </p>

  <p>
    Asistente modular y enfocado en privacidad construido en <strong>n8n</strong> que conecta
    <strong>Google Gemini</strong>, <strong>Jellyfin</strong>, <strong>Seerr (Jellyseerr/Overseerr)</strong>,
    <strong>Radarr</strong>, <strong>Sonarr</strong>, <strong>Prowlarr</strong>, <strong>qBittorrent</strong>
    y <strong>TMDB</strong>.
  </p>

  <p>
    <a href="https://jonathancr29.github.io/jellybot/?lang=es"><img src="https://img.shields.io/badge/🚀%20Demo%20en%20Vivo-Probar%20Simulador%20Interactivo-8B5CF6?style=for-the-badge" alt="Probar Demo Interactivo" /></a>
  </p>

  <p>
    <img src="https://img.shields.io/badge/n8n-23%20Workflows%20Modulares-EA4B71?style=flat-square" alt="n8n" />
    <img src="https://img.shields.io/badge/Telegram-Bot%20API-26A5E4?style=flat-square" alt="Telegram" />
    <img src="https://img.shields.io/badge/IA-Gemini%20Flash%20Lite-4285F4?style=flat-square" alt="Gemini" />
    <img src="https://img.shields.io/badge/Licencia-GPLv3-blue?style=flat-square" alt="Licencia: GPLv3" />
  </p>
</div>

---

> **Aviso:** JellyBot es un proyecto comunitario independiente. **No** está afiliado ni respaldado por Jellyfin, Seerr, Radarr, Sonarr, Prowlarr, qBittorrent, TMDB, Telegram ni n8n. No aloja ni distribuye contenido multimedia; únicamente automatiza la gestión de tu propio servidor personal.

---

## ¿Qué resuelve JellyBot?

Administrar un servidor privado de Jellyfin para familia y amigos suele implicar explicar varias apps web, responder mensajes de *"¿tienes esta peli?"*, aprobar descargas a mano y liberar espacio en disco periódicamente.

**JellyBot** concentra toda esa experiencia en un solo chat de Telegram, manteniendo el consumo de IA al mínimo: todos los comandos operativos corren con **0 tokens** y el agente de IA se reserva únicamente para búsquedas en lenguaje natural, tramas, cartelera y recomendaciones personalizadas.

---

## Vista previa y Demo Interactivo

> **[🚀 Abrir el Demo Interactivo en el Navegador](https://jonathancr29.github.io/jellybot/?lang=es)** — prueba sin instalar nada el login guiado en 2 pasos, búsqueda con IA, `/requests` en vivo, reciclaje por niveles (`🌱 Base → 🥈 Plata`) y la vista Invitado vs Admin (con datos ficticios).

<table>
  <tr>
    <td align="center" width="50%">
      <img src="assets/preview-search.png" alt="Búsqueda IA y solicitud en un toque" width="320" /><br />
      <strong>Búsqueda IA y Solicitud en 1 Toque</strong><br />
      <sub>Tarjeta con póster, sinopsis, enlace a tráiler y disponibilidad</sub>
    </td>
    <td align="center" width="50%">
      <img src="assets/preview-requests.png" alt="Descargas en vivo con porcentaje y ETA" width="320" /><br />
      <strong>Descargas en Vivo (<code>/pedidos</code>)</strong><br />
      <sub>Porcentaje y ETA real vía Radarr/Sonarr/qBittorrent, vencimientos y pestaña Viendo ahora</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <img src="assets/preview-recycle.png" alt="Programa de reciclaje por niveles" width="320" /><br />
      <strong>ReciCard por Niveles (<code>/recicard</code>)</strong><br />
      <sub>Avisos tras terminar de ver y mejora automática de cuotas en Seerr</sub>
    </td>
    <td align="center" width="50%">
      <img src="assets/preview-status.png" alt="Salud del servidor y perfil de usuario" width="320" /><br />
      <strong>Salud del Servidor y Perfil (<code>/status</code> · <code>/perfil</code>)</strong><br />
      <sub>Estado en vivo de los 6 servicios para admin y cuotas/gustos del usuario</sub>
    </td>
  </tr>
</table>

---

## Funciones principales

- **Descubrimiento en lenguaje natural e inteligencia de series (Agente IA):** busca por trama (*"la peli del robot que limpia basura"*), consulta sagas, revisa estrenos en cine MX y tendencias (`/trending`) o pide recomendaciones personalizadas consultando herramientas en vivo (Jellyfin + TMDB, sin inventar). En series cruza **los episodios reales cargados en Jellyfin** contra el último emitido y la fecha exacta del próximo estreno en TMDB (respondiendo en texto plano si el próximo capítulo aún no se emite). Incluye fallback dual (`gemini-3.5-flash-lite` + `gemini-3.1-flash-lite`) y compresión condicional de prompt.
- **Login guiado en 2 pasos (`ForceReply`):** cualquier usuario pulsa **`🔐 Iniciar sesión con Jellyfin`**, escribe su usuario y luego su contraseña. El mensaje con la clave se borra al instante, jamás se guarda en tablas y se autentica mediante un sub-workflow sin historial de ejecuciones.
- **Fichas con póster, selector de temporada y alarmas (`/alarmas`):** tarjetas limpias con sinopsis, enlace a tráiler en YouTube, disponibilidad real en Jellyfin, selector de 1 temporada, botón **`⏰ Para después`** (recordatorios a las 10:00 AM: *Este viernes*, *En 3/7/14 días*, máx. 5 activos), atajos naturales sin IA para consultar tus alarmas o pedidos (*"¿me puedes decir mis alarmas?"*, *"¿cómo van mis pedidos?"*), deduplicación de solicitudes compartidas y aprobación admin (`✅ Aprobar` / `❌ Rechazar`).
- **Descargas en vivo y Viendo ahora (`/pedidos`):** porcentaje real y ETA desde qBittorrent vía Radarr/Sonarr, pestaña inline **`▶️ Viendo ahora`** y reconciliación bidireccional con verificación de estado visto en Jellyfin.
- **Caducidad automática y ReciCard por niveles (`/recicard`):**
  - Las solicitudes de invitados vencen automáticamente (**3 días** películas, **7 días** temporadas) con recordatorio 24 h antes y botón **`📌 Conservar`** para el admin.
  - Cuando un invitado termina de ver una película o temporada completa en Jellyfin (`>= 10 min`), JellyBot le ofrece liberar espacio antes de vencer a cambio de puntos:
    - 🎬 Película reciclada: **`+1 pt`** · 📺 Temporada reciclada: **`+2 pts`** · ⏳ Vence sin reciclar: **`-1 pt`**
    - **🌱 Base (`0–4 pts`):** `1 peli / 7d` · `1 temp / 7d`
    - **🥈 Plata (`5–9 pts`):** `2 pelis / 7d` · `1 temp / 7d`
    - **🥇 Oro (`10 pts`):** `3 pelis / 7d` · `2 temps / 10d`
  - Las cuotas se actualizan solas en Seerr sin pisar límites ilimitados o manuales del administrador.
- **Borrado seguro y respuesta instantánea de botones:** antes de retirar archivos por reciclaje o vencimiento, `Delete Media From Arr And Seerr` comprueba si otro usuario activo comparte la solicitud; si es compartida, conserva los archivos en disco. Un nodo central `answerCallbackQuery` apaga el spinner de Telegram en `<150 ms` en las 23 rutas de botones.
- **Dato cinéfilo diario y perfil de visionado:** sincronización nocturna de historial para mejores recomendaciones y efeméride real verificada de Wikipedia *On This Day* una vez al día.
- **Menús diferenciados y panel admin completo:** menú general limpio de 8 comandos (`/recientes`, `/trending`, `/pedidos`, `/alarmas`, `/msg`, `/recicard`, `/perfil`, `/ayuda`) y menú privado de admin de 10 comandos vía `scope: chat`: `/admin` (panel interactivo), `/status` (6 servicios en vivo + botón `🔁 Sincronizar pedidos`), `/usuarios`, `/perfil <usuario>`, `/pedidos todos`, `/msg <usuario|todos>`, `/cuota`, `/reset`, `/resetia`, `/recicla`, `/asignar`, `/reply` (todos con plantillas copiables al enviarlos vacíos) y alertas centralizadas de error (`Notify Workflow Error`).

---

## Arquitectura (23 workflows modulares en n8n)

JellyBot v2.1 suma **23 workflows** (`532` nodos en total) respaldados por **6 Data Tables** de n8n:

```mermaid
flowchart LR
    subgraph Users["Clientes Telegram"]
        TG_G["Invitados y Familia"]
        TG_A["Administrador"]
    end

    subgraph N8N["n8n Autohospedado (23 Workflows Modulares)"]
        ORCH["JellyBot v2.1\nOrquestador y Router de 23 Botones"]
        FAST["Comandos 0 Tokens\n/recientes, /pedidos, /alarmas, /recicard, /perfil, /status"]
        ADMIN["Handle Admin Commands v2.1\n10 Comandos Admin"]
        AGENT["Agente IA Gemini\nBúsqueda Natural y Episodios TV"]
        HOOKS["Webhooks (X-Webhook-Secret)\nJellyfin Item Added y Eventos Seerr"]
        CRONS["6 Crons Programados\nAlarmas, Reciclaje, Caducidad, Sync, Perfiles, Trivia"]
        DB[("6 n8n Data Tables\nusers · requests · reports · reminders · trivia · ops")]
    end

    subgraph External["IA y Metadatos"]
        GEMINI["Google Gemini"]
        TMDB["TMDB API"]
        WIKI["Wikipedia On This Day"]
    end

    subgraph Media["Stack Local de Medios"]
        JF["Jellyfin"]
        SEERR["Seerr (Jellyseerr/Overseerr)"]
        ARR["Radarr y Sonarr"]
        QBIT["Prowlarr y qBittorrent"]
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
    JF -->|"Webhooks"| HOOKS
    SEERR -->|"Webhooks"| HOOKS
    CRONS <--> JF
    CRONS <--> ARR
    CRONS <--> SEERR
```

| Categoría | Workflows | Responsabilidad |
|---|---|---|
| **Orquestador** | `JellyBot v2.1` | Trigger de Telegram, control de acceso, login guiado en 2 pasos, comandos sin IA, agente Gemini con fallback dual, spinner instantáneo y enrutador de 23 acciones por botón. |
| **Panel Admin** | `Handle Admin Commands v2.1` | Sub-workflow exclusivo de administrador con 10 comandos (`/admin`, `/usuarios`, `/asignar`, `/cuota`, `/reply`, `/reset`, `/sync`, `/resetia`, `/msg`, `/recicla`). |
| **Tools de IA (3)** | `Query Jellyfin Library`, `Search TMDB and Check Jellyfin`, `Get Jellyfin User Progress` | Herramientas de solo lectura invocadas en vivo por Gemini (incluye episodios reales por temporada en Jellyfin y fechas de estreno TMDB). |
| **Solicitudes y Niveles (5)** | `Authenticate Seerr User`, `Get Seerr User Quota`, `Create Seerr Media Request`, `Reset Seerr User Requests`, `Apply Reward Tier Update` | Autenticación, cuotas, creación segura de solicitudes y ascensos/descensos de nivel en Seerr. |
| **Vistas en Vivo (2)** | `Format Requests Status View`, `Check Media Server Status` | Progreso/ETA en Radarr/Sonarr y monitor de salud de 6 servicios. |
| **Webhooks (2)** | `Notify Seerr Events via Telegram`, `Notify Jellyfin Item Added via Telegram` | Avisos multi-usuario protegidos con `X-Webhook-Secret`, seguimiento de episodios y vencimientos. |
| **Crons (6)** | `Process Scheduled Media Reminders`, `Check Watched Guest Requests`, `Clean Up Expired Guest Requests`, `Sync Requests With Jellyfin And Arr`, `Sync Jellyfin Watch Profiles`, `Generate Daily Cinema Trivia` | Alarmas diarias 10:00 AM, ofertas de reciclaje, limpieza por vencimiento (`-1 pt`), reconciliación bidireccional, perfiles de visionado y efeméride diaria. |
| **Servicios compartidos (3)** | `Delete Media From Arr And Seerr`, `Send Daily Cinema Trivia If Due`, `Notify Workflow Error` | Borrado seguro con bloqueo de concurrencia, envío seguro de trivia y alertas de fallo al admin. |

---

## Guía rápida de instalación

> **Nota:** Este repositorio se comparte como referencia abierta y plantilla funcional. Al importar los workflows en tu propia instancia de n8n deberás enlazar tus credenciales, Data Tables e IDs de sub-workflows una sola vez.

### 1. Requisitos previos
- **n8n** autohospedado (v2.x con Data Tables)
- **Bot de Telegram** creado en [@BotFather](https://t.me/BotFather)
- **API Key de Google Gemini** (`gemini-3.5-flash-lite` + `gemini-3.1-flash-lite`)
- **TMDB Read Access Token** (Bearer)
- **Stack local de medios:** Jellyfin, Seerr, Radarr, Sonarr *(opcionales: Prowlarr y qBittorrent)*

### 2. Crear credenciales en n8n
Crea estas 8 credenciales en tu instancia (los JSON nunca contienen secretos):
1. `Telegram account` (`telegramApi`)
2. `Jellyfin Search` (`httpHeaderAuth` — header `X-Emby-Token`)
3. `Seer API Key` (`httpHeaderAuth` — header `X-Api-Key`)
4. `Radarr API Key` (`httpHeaderAuth` — header `X-Api-Key`)
5. `Sonarr API Key` (`httpHeaderAuth` — header `X-Api-Key`)
6. `TMDB Read Access Token` (`httpBearerAuth`)
7. `Google Gemini(PaLM) Api account` (`googlePalmApi`)
8. `JellyBot Webhook Secret` (`httpHeaderAuth` — header `X-Webhook-Secret`)

### 3. Crear las 6 Data Tables
Consulta el esquema exacto de columnas y tipos en [docs/DATABASE_SCHEMA.md](docs/DATABASE_SCHEMA.md).

### 4. Importar y configurar
1. Importa los 23 archivos JSON de `workflows/` en una carpeta de tu n8n.
2. Reemplaza los placeholders por los datos de tu servidor:
   - `YOUR_ADMIN_TELEGRAM_CHAT_ID` → tu ID numérico de Telegram
   - `http://YOUR_JELLYFIN_HOST:8096`, `http://YOUR_SEERR_HOST:5055`, `http://YOUR_RADARR_HOST:7878`, `http://YOUR_SONARR_HOST:8989`, `http://YOUR_PROWLARR_HOST:9696`, `http://YOUR_QBITTORRENT_HOST:8080`
   - `https://jellyfin.example.com` y `https://n8n.example.com`
3. Re-vincula tus credenciales, Data Tables y referencias de sub-workflows (y asigna `Notify Workflow Error v2.1` como `errorWorkflow`, dejando fuera `Authenticate Seerr User v2.1` por privacidad de contraseñas).
4. Configura los webhooks en **Jellyfin** (`Item Added` → `/webhook/jellybot-jellyfin`) y **Seerr** (`MEDIA_PENDING`, `MEDIA_DECLINED`, `MEDIA_AVAILABLE` → `/webhook/jellybot-seerr`) enviando el header `X-Webhook-Secret`.
5. Publica primero los sub-workflows y al final `JellyBot v2.1`.

---

## Roadmap de escalabilidad (1,000–2,000 usuarios)

La arquitectura actual con Data Tables está optimizada para homelabs privados (`1–25` usuarios). Para escalar a **1,000 usuarios** (con holgura hasta **2,000**):
1. **25–200 usuarios:** paginar `/usuarios` y `/pedidos todos`, sustituir `returnAll: true` por consultas filtradas, sincronizar perfiles solo de usuarios activos y archivar filas terminales viejas.
2. **200–2,000 usuarios:** migrar las 6 tablas a **PostgreSQL** con índices y locks transaccionales, activar **n8n Queue Mode (Redis + 2–4 workers)**, cachear colas Radarr/Sonarr e índice de catálogo, usar tier de pago en Gemini y aplicar *throttling* en envíos masivos de Telegram.

---

## Script de sanitización

Para publicar tus propias actualizaciones sin exponer datos privados, usa [`scripts/sanitize-workflows.ps1`](scripts/sanitize-workflows.ps1) junto con una copia local de [`scripts/sanitize.example.json`](scripts/sanitize.example.json) (`*.local.json` está ignorado en `.gitignore`).

---

## Contribuciones y Licencia

¡Se aceptan ideas, forks, mejoras y traducciones! Revisa [CONTRIBUTING.md](CONTRIBUTING.md).

Distribuido bajo licencia **GNU General Public License v3.0 (GPL-3.0)** — Copyright © 2026 **[@jonathancr29](https://github.com/jonathancr29)**.
