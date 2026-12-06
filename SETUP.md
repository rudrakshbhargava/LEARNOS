# RUDRAX — Step-by-Step Setup Guide (Windows 11)

## 1. Installing & Running RUDRAX (Desktop App)

### Option A — Run the Windows Installer (Recommended)
1. Double-click `release\RUDRAX-Setup.exe`.
2. Choose your install directory (or keep default) and allow Desktop / Start Menu shortcuts.
3. Launch **RUDRAX** from your Start Menu or the `RUDRAX` Desktop shortcut.

### Option B — Portable Executable
- Double-click `release\RUDRAX-Portable.exe` from any folder.
- User data persists under `%APPDATA%\RUDRAX` (with automatic non-destructive fallback if a legacy `%APPDATA%\LEARNOS` library already exists on first launch).

### Option C — From Source (Developers)
Requirements: **Node.js 20+** and **Windows 10/11**.

```powershell
npm install
npm run typecheck
npm run build
npm run dist
```

---

## 2. Optional Tools: Java JDK 21 & FFmpeg

### Java Compiler (Practice -> Java IDE)
RUDRAX scans `JAVA_HOME`, `PATH`, `C:\Program Files\Java`, `Eclipse Adoptium`, `%LOCALAPPDATA%\Microsoft\WinGet\Packages`, and `~\.jdks`.
- If missing, open **Practice -> Java** or **Settings** to install Eclipse Temurin 21 automatically.

### FFmpeg Media Engine (Remux / Transcode / MKV Support)
RUDRAX auto-discovers `ffmpeg.exe` & `ffprobe.exe` across WinGet (`Links` & `Gyan.FFmpeg*`), Chocolatey, Scoop, `C:\ffmpeg\bin`, and `PATH`.
- To install on Windows 11:
  ```powershell
  winget install -e --id Gyan.FFmpeg
  ```
- Open **Settings -> Integrations -> FFmpeg Engine** and click **Recheck** to verify detection at any time. (When missing, RUDRAX gracefully skips transcoding and surfaces the WinGet hint without crashing.)

---

## 3. Integrations & Encrypted Vault (`Settings -> Integrations`)

All secrets (Telegram `api_id`, `api_hash`, `telegram_session`, and AI provider keys) are encrypted on Windows via Electron `safeStorage` (DPAPI) inside local SQLite `user_secrets` — never stored in plaintext config files.

### Telegram Courses (MTProto via GramJS)
1. Create an app at [my.telegram.org](https://my.telegram.org) to get your numeric `api_id` and `api_hash`.
2. Open **Settings -> Integrations -> Telegram MTProto** and save them cleanly (or set `TELEGRAM_API_ID` / `TELEGRAM_API_HASH` in `.env` during local dev).
3. Open **Courses -> Import -> Telegram Channel**, sign in with phone / OTP / optional 2FA password (or test without credentials using the built-in **Demo Channel** scanner), review grouped lessons, and import.

### AI Study Assistant (`Ctrl+J`)
1. Open **Settings -> Integrations -> AI Provider** (or `.env`: `GEMINI_API_KEY`, `ANTHROPIC_API_KEY`, `OPENAI_API_KEY`, or `AI_API_KEY`).
2. Choose **Google Gemini**, **Anthropic Claude**, **OpenAI**, **Local Ollama** (`ollama run llama3.2`), or the zero-key **Offline Coach / Demo Engine**.

---

## 4. Optional Environment Configuration (`.env`)

All core workflows (DSA Sheet, Courses, Java IDE, PDF Focus Mode, Notes, FSRS Flashcards, Planner, and `.zip` backups) work **100% offline**. See [`.env.example`](./.env.example) for Google OAuth PKCE & optional Supabase metadata sync keys, and [`supabase/migrations/001_init.sql`](./supabase/migrations/001_init.sql) if setting up Supabase RLS sync.

---

## 5. Keyboard Shortcuts

- **Toggle Auto-Hide Dock / Sidebar:** `Ctrl+B` (`Cmd+B`)
- **Command Palette:** `Ctrl+K`
- **AI Study Assistant Drawer:** `Ctrl+J`
- **PDF Focus Mode:** `F` (toggle), `Esc` (exit), `ArrowLeft` / `ArrowRight` / `PageUp` / `PageDown`
- **Run Java Code in IDE:** `Ctrl+Enter`
- **Global Quick Capture Inbox:** `Ctrl+Alt+N`
- **Floating Video Player:** `Ctrl+Alt+P` (`Ctrl+Alt+Space` global Play/Pause)
