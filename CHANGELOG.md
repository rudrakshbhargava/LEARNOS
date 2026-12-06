# RUDRAX Changelog & Verification Record

> Transitioned from **LEARNOS v2** to **RUDRAX** on branch `rudrax/redesign`.
> Backup of prior user data created before edits: `%APPDATA%\LEARNOS.backup-20261205` and `%APPDATA%\Electron.backup-20261205`.

---

## 1. Layering Architecture (Strictly Enforced)

| Surface | Material / Class | Rules Verified |
| :--- | :--- | :--- |
| **App Chrome & Controls** | Liquid Glass (`.glass`, `.glass-strong`, `.glass-sheet`, `.liquid-glass-bar`, `.liquid-glass-sidebar`) | Used for floating header bar, auto-hide dock, modals, context menus, switches, tabs, and AI drawer shell. |
| **Dashboard & KPI Bento** | Neo-Mac (`.neo-card`, `.neo-widget-bar`, `.neo-butter`, `.neo-mint`, `.neo-sky`, `.neo-pink`, `.neo-lilac`) | Opaque card surfaces, `backdrop-filter: none`, `2px` `#0B0B0F` borders, `6px 6px 0` hard shadows, decorative `aria-hidden` traffic lights, zero blur stacked on blur. |
| **Dynamic Island** | Solid Capsule (`.rudrax-island`) | Solid `#0A0B0F` background (`rgb(10, 11, 15)`), zero `backdrop-filter`, coalesced notifications and progress states. |
| **Reading / Coding Panes** | Opaque Content Surfaces | Monaco Java IDE, Notes TipTap editor, PDF Focus reader (`pdfjs-dist`), and `[data-testid="ai-messages-feed"]` (`backdropFilter: "none"`). |

---

## 2. Work Classes Applied

### Type A — Visual Restyles
- **Design Tokens & Primitives (`src/styles/liquid-glass.css`, `src/index.css`)** [`7b33254`]: Light/Dark mesh wallpapers, Liquid Glass elevation levels, Neo-Mac palette & shadows, global `:focus-visible` accent outlines (`2.5px`), and `@media (prefers-reduced-motion: reduce)` / `@media (prefers-reduced-transparency: reduce)` fallbacks.
- **Shared Controls (`src/components/ui/SurfaceStates.tsx`)** [`9ddf14d`]: Unified Loading / Empty / Error / Offline `StatePanel`, `.glass-switch`, `.glass-tab-list`, `.glass-menu`, `.glass-tooltip`, range inputs.
- **Neo-Mac Bento Dashboard (`src/pages/HomePage.tsx`, `src/components/ui/NeoTrafficLights.tsx`, `src/hooks/useCountUp.ts`)** [`4171ad1`]: Bento widgets with traffic-light window bars, single primary **Continue / Import Course** CTA, animated metric count-ups honoring reduced motion, 53-week GitHub consistency grid.
- **Remaining Screens (`BooksPage.tsx`, `NotesPage.tsx`, `FlashcardsPage.tsx`, `PlannerPage.tsx`, `BookmarksPage.tsx`, `ContinueWatchingPage.tsx`, `CourseLearnPage.tsx`)** [`5a8aa5c`]: Unified `StatePanel` loading/empty/error states and opaque editor surfaces across `1280px` and `360px` viewports.

### Type B — Approved Upgrades
- **B1 Courses Netflix-Style Carousel (`src/pages/CoursesPage.tsx`)** [`79c2532`]: Horizontal `.netflix-track` rows (`scroll-snap-type: x proximity`), pointer-only `1.12` hover zoom with edge-aware `.netflix-edge-left` / `.netflix-edge-right` transform origins, `250ms` glass quick-info panel, mouse drag-to-scroll (`>5px` click suppression), edge arrows, roving `tabindex` keyboard nav (`ArrowLeft`/`ArrowRight`/`Home`/`End`/`Enter`), source badges (`Local`, `YouTube`, `Telegram`).
- **B2 Practice Studio & Monaco Java IDE (`src/pages/PracticeStudioPage.tsx`, `src/components/MonacoJavaIde.tsx`, `electron/main/services/javaCompiler.ts`)** [`3837f7f`]: Fixed `<md` collapse, fixed stale `Ctrl+Enter` `stdin`/test-case closure bugs, added `ResizeObserver` `editor.layout()`, hardened JDK multi-path discovery & `12s` `javac` timeout, restyled IDE chrome (glass toolbar + opaque editor + `glass-strong` console).
- **B3 PDF Focus Mode (`src/components/LibraryDocumentReader.tsx`)** [`ee4bbf1`]: `[data-testid="pdf-focus-toggle"]`, floating `[data-testid="pdf-focus-hud"]`, `[data-testid="pdf-focus-exit"]`, `F` toggle, `Esc` exit, `ArrowLeft`/`ArrowRight`/`PageUp`/`PageDown` navigation, touch tap HUD reveal, optional fullscreen.
- **B4 Auto-Hide Dock Sidebar (`src/components/AppShell.tsx`, `src/context/AppContext.tsx`)** [`66a595e`, updated `#17`]: Floating glass drag bar, `[data-testid="dock-hot-edge"]` hover reveal with `260ms` grace timer, Pin/Unpin + `Ctrl/Cmd+B`, pointer item magnification, focus reveal, responsive `<768px` fixed overlay drawer (`max-md:`) with tap-outside scrim and `[data-testid="dock-toggle-btn"]` trigger.
- **B5 Dynamic Island & Toast Routing (`src/lib/islandBus.ts`, `src/components/DynamicIsland.tsx`, `src/components/ToastContainer.tsx`, `electron/preload/index.ts`, `src/context/AppContext.tsx`)** [`a6966d4`]: Routed app toasts, offline/online transitions, and `rudrax:island:event` main-process progress events into the solid `#0A0B0F` Dynamic Island.

#### Dynamic Island & Toast Call Sites Wired (`pushToast` / `emitIsland`)
Every `pushToast(...)` call flows into `AppContext.tsx:146` (`emitIsland({ id, kind: type, title, description, source: 'toast' })`), alongside `online`/`offline` listeners at `AppContext.tsx:164,175` and IPC subscription `rudrax:island:event` at `AppContext.tsx:191`:

- `src/components/AiAssistantDrawer.tsx`: lines 247, 255, 267, 429
- `src/components/CourseFormModal.tsx`: lines 77, 81
- `src/components/ImportModal.tsx`: lines 199, 224, 253
- `src/components/LibraryDocumentReader.tsx`: lines 410, 434, 494, 516
- `src/components/MonacoJavaIde.tsx`: lines 322, 341, 343
- `src/context/AppContext.tsx`: lines 146, 164, 175, 191, 207, 373
- `src/pages/AuthPage.tsx`: lines 20, 27, 30
- `src/pages/BooksPage.tsx`: lines 25, 40, 47, 51
- `src/pages/CourseLearnPage.tsx`: lines 93, 214, 268, 270, 300, 302, 384, 390, 483
- `src/pages/CoursesPage.tsx`: lines 395, 771
- `src/pages/DsaSheetPage.tsx`: lines 110, 113, 129, 142, 146, 153, 160
- `src/pages/FlashcardsPage.tsx`: lines 84, 180, 183, 200
- `src/pages/NotesPage.tsx`: lines 114, 119
- `src/pages/PlannerPage.tsx`: lines 159, 166, 172, 184, 191
- `src/pages/PracticeStudioPage.tsx`: line 272
- `src/pages/SettingsPage.tsx`: lines 89, 92, 105, 117, 130, 132, 150, 152, 170, 602, 604, 619, 667, 756, 771, 837

### Type C — New Capabilities
- **C1 DSA Sheet (`electron/main/services/dsaService.ts`, `src/pages/DsaSheetPage.tsx`, `resources/DSA_Master_Tracker.xlsx`)** [`7ca88e0`]: Added `exceljs` importer parsing all 18 numbered sheets (`01`..`18`, `694` problems, `197` Must-Do items, including hidden URL/Solve/Solution/Video columns), `/dsa` filterable workspace, inline notes/rating persistence, CSV export, `activity_sessions` sync, and Home `[data-testid="neo-dsa-tile"]`.
- **C2 Telegram Courses (`electron/main/services/telegramService.ts`, `src/components/ImportModal.tsx`)** [`edd24b6`]: Integrated `telegram` (GramJS MTProto) in main process with DPAPI `safeStorage` credential/session storage, channel picker, scanner + Demo Channel mode, grouping review, `/media/video/:targetId` loopback streaming, offline file cache, Course badge, and Home `[data-testid="neo-telegram-continue"]` card.
- **C3 AI Assistant (`electron/main/services/aiService.ts`, `src/components/AiAssistantDrawer.tsx`)** [`8f52960`]: Unified DPAPI key vault, Liquid Glass side sheet (`Ctrl+J`), opaque `[data-testid="ai-messages-feed"]`, Markdown fenced code blocks, `/dsa` context awareness, 3-level DSA Hint Ladder, and Demo/Offline fallback mode.
- **C4 RUDRAX Identity & Packaging (`package.json`, `electron/main/index.ts`, `electron/main/paths.ts`, `branding/rudrax.ico`, `app/create-desktop-shortcut.ps1`)** [`96255b8`]: Renamed product (`RUDRAX`), `appId` (`com.rudrax.desktop`), pinned `%APPDATA%\RUDRAX`, non-destructive legacy `%APPDATA%\LEARNOS` library fallback, single-instance lock, NSIS & Portable Windows installers.
- **C5 FFmpeg Media Service (`electron/main/services/ffmpegService.ts`, `electron/main/ipc.ts`)** [`962e384`]: Auto-discovery (`WinGet`, `C:\ffmpeg\bin`, Chocolatey, Scoop, `PATH`), health checks, `probeMedia`, thumbnail generation, Dynamic Island transcode progress, cancellation, and missing-binary hint (`winget install -e --id Gyan.FFmpeg`).
- **Settings -> Integrations (`src/pages/SettingsPage.tsx`, `electron/main/services/secretsService.ts`)** [`ccf593b`]: Encrypted Telegram MTProto, AI Provider, FFmpeg Engine diagnostics + Recheck, and Local Vault status cards.

### Type D — Bugs Fixed
1. **Practice Split Collapse on `<768px` & Zero-Height Monaco IDE (`src/pages/PracticeStudioPage.tsx`, `src/components/MonacoJavaIde.tsx`)**: Fixed horizontal split crushing IDE to narrow strip; stacked vertically below `md` with `min-h-[220px]` and `ResizeObserver` `editor.layout()`.
2. **Stale `Ctrl+Enter` Closure in Monaco IDE (`src/components/MonacoJavaIde.tsx`)**: Added `stdinRef`, `casesRef`, `handleRunRef`, and `scheduleAutosaveRef` plus unmount timeout cleanup so keyboard runs always execute the latest code and stdin/test cases.
3. **Java Compiler Path Discovery & Hang Protection (`electron/main/services/javaCompiler.ts`)**: Added WinGet/LocalAppData JDK scans, comment-stripping in `detectJavaClassName`, `12s` `javac` timeout, and explicit stderr truncation markers.
4. **Course Load Error Misclassified as Missing Course (`src/pages/CourseLearnPage.tsx`)**: Separated `courseLoadError` (Retry `StatePanel`) from missing-course empty state.
5. **Spreadsheet Formula Injection in DSA CSV Export (`electron/main/services/dsaService.ts`)**: Neutralized leading `=`, `+`, `-`, `@`, `\t`, `\r` cells with a leading `'` in `exportDsaCsv`.
6. **Pinned Dock Overlapping Content on `<768px` (`src/components/AppShell.tsx`)**: Scoped pinned left-rail layout strictly to `md:` (`>=768px`) so `<768px` always renders the dock as a dismissed off-canvas `.glass-sheet` drawer until opened via `[data-testid="dock-toggle-btn"]` or edge strip.

---

## 3. Selector & Contract Preservation

Verified via `node scripts/snapshot-selectors.cjs --verify` against `docs/baseline-selectors.json`:
- `missingIds`: `[]` (`1/1` preserved)
- `missingData`: `[]` (`2/2` preserved)
- `missingRoutes`: `[]` (`17/17` preserved)
- `missingAria`: `["LEARNOS Logo"]` (`7/8` unchanged; intentionally updated `"LEARNOS Logo"` -> `"RUDRAX Logo"` in `src/components/LearnOsLogo.tsx` as part of approved C4 brand rename).

---

## Cinematic Console v2 (`rudrax/cinematic-v2`)

### Overview
- **Type A (Visual Restyle):** Removed all neobrutalist tokens, utility classes, traffic-light dots, hard offset shadows, thick dark borders, and pastel tile fills across CSS, pages, components, and docs. Adopted the dark-first `--cc-*` Cinematic Console design system (`#0B0D14` base, `#11141D` surface, `#161A26` raised, `#5B9BFF` dark accent) with WCAG AA verified contrast and full light-mode parity. Redesigned the Home Dashboard with a Hero billboard (`Continue` CTA + 0.3x parallax + ambient cover tint), PS5-style gliding focus Quick Jump shelf, horizontal Netflix-style `CinematicCourseRow` carousels, PS5-inspired Achievement & Telemetry shelf, and Compact Recent Activity strip while keeping every existing widget, filter, ID, selector, and `aria-label` intact.
- **Type B (Course Player Upgrade):** Upgraded `src/components/GlassVideoPlayer.tsx` and `src/pages/CourseLearnPage.tsx` with `Theater` mode (persisted), static ambient blur canvas, native YouTube `controls: 1` (removing the stale local codec/FFmpeg error banner on YouTube lessons), shimmer skeleton + opacity fade-in, read-only mirrored progress strip with `Saving…`/`Saved`/`Couldn't save, retrying` save indicator, collapsible keyboard-navigable virtualized curriculum rail, dismissible `Resumed at` + `Start over` chip, `Up next` 5s auto-advance card (pausing on hover/focus with persisted toggle), `N`/`P`/`T` shortcuts + Shortcuts popover, and mapped YouTube error cards (`2`, `5`, `100`, `101`/`150`, offline).
- **Type D (Progress Tracking Bug Fix):** Coupled playback ticks directly to persistence and live UI propagation.

### Progress Bug: Root Cause, Fix & Verification Table
| Symptom | Root Cause | Fix | Test |
|---|---|---|---|
| Watching a partial lecture left course/dashboard % at `0%` | Course % divided `completedLectures / totalLectures` (`Math.round`), ignoring partial timestamps | Replaced with watch-time-weighted `computeCourseProgressAggregate` in `learning.ts` and `progressEngine.ts`; shared across `getCourseDetail`, `getCourseSummaryRows`, and `dashboardService.ts` | `tests/progressEngine.test.mjs`, `scripts/repro-progress-bug.cjs --assert-fixed` |
| Seeking/switching dropped or clobbered `lastPositionSeconds` to `0` | Early `0s` buffering ticks overwrote stored `last_position_seconds`; `powerMonitor.getSystemIdleTime()` could suppress passive watch ticks; `flush` was missing on teardown | Added monotonic `max_position_seconds`, early-0 clobber guard, 500ms playing-only YT polling, 2s throttle + flush on pause/seek/ended/unload/lesson-switch in `ProgressTracker` (`progressEngine.ts`), and `v5_cinematic_progress_engine` additive DB migration | `tests/progressEngine.test.mjs` (10 tests), `scripts/repro-progress-bug.cjs --assert-fixed`, `scripts/verify-cinematic-v2.cjs` |
| Lesson row / course header / dashboard hero did not update live | `CourseLearnPage` only updated local state; `AppContext` & `HomePage` relied on reload/focus | Added reactive `ProgressStore` (`src/lib/progressEngine.ts`) + `useProgressStore.ts` subscribed by `AppContext`, `CourseLearnPage`, and `HomePage` | `scripts/verify-cinematic-v2.cjs` (live 38s playback -> header & home hero >= 3%) |

### Course Completion Percentage Formula
- **Old:** `Math.round((completedLectures / totalLectures) * 100)` (`0%` until a whole lesson finished).
- **New:** Sum each lesson's credit `isCompleted ? duration : min(duration, max(lastPositionSeconds, maxPositionSeconds, watchedSeconds))` divided by total known duration (capped at `99%` while lessons remain incomplete), with proportional fallback for unknown-duration (`0s` / `Live`) lessons.

### New Design Tokens, Primitives & Modules
- **Tokens (`src/styles/liquid-glass.css`):** `--cc-bg`, `--cc-bg-raised`, `--cc-surface`, `--cc-surface-hi`, `--cc-line`, `--cc-text`, `--cc-text-dim`, `--cc-text-faint`, `--cc-accent`, `--cc-accent-fill`, `--cc-ok`, `--cc-warn`, `--cc-focus`, `--cc-glow`, `--cc-shadow-card`, `--cc-shadow-lift`, `--cc-scrim`, `--cc-progress-track`, `--cc-progress`, `--hue-courses/practice/reading/dsa/activity`.
- **Classes:** `.cc-surface`, `.cc-card`, `.cc-card-header`, `.cc-stat`, `.cc-interactive`, `.cc-btn`, `.cc-btn-hero`, `.cc-btn-primary`, `.cc-badge`, `.cc-progress`, `.cc-progress-fill`, `.cc-edge-*`, `.dock-item-active`, `.netflix-row`, `.netflix-card`, `.netflix-card-hover`.
- **Modules:** `src/lib/progressEngine.ts`, `src/lib/playerAdapter.ts`, `src/hooks/useProgressStore.ts`, `src/components/CinematicCourseRow.tsx`, `docs/progress-engine.md`, `tests/progressEngine.test.mjs`, `scripts/check-contrast.mjs`, `scripts/repro-progress-bug.cjs`, `scripts/verify-cinematic-v2.cjs`.

---

## 4. Security Notes

- **Encrypted Credential Storage:** All user-supplied secrets (`telegram_api_id`, `telegram_api_hash`, `telegram_session`, `ai_key_*`) are encrypted in main process via Electron `safeStorage` (Windows DPAPI) and stored inside SQLite `user_secrets`; zero secrets are written to renderer storage or console logs.
- **Telegram Access-Control & Rate Discipline:** GramJS MTProto runs solely in `electron/main/services/telegramService.ts`, only scans channels explicitly selected by the signed-in user in the picker, never bypasses private channel access controls, and respects interactive FloodWait / OTP / 2FA prompts.
- **CSP & Loopback Isolation:** `electron/main/security.ts` restricts renderer `connect-src` to `127.0.0.1` loopback + YouTube metadata APIs (blocking direct renderer access to arbitrary hosts or AI key endpoints), adds `base-uri 'self'` and `form-action 'self'`, and blocks known ad/telemetry trackers across main and practice partitions.

---

## 5. Flagged, Not Implemented

- **Watched-Ranges Interval Deduplication:** Exact interval union tracking (`[start, end]` watched segments) is outside the `<= 0` regression fix scope (`v5_cinematic_progress_engine` stores monotonic `max_position_seconds` + `last_position_seconds` + cumulative `watched_seconds`); deferred to avoid altering strict completion rules mid-release.
- **Custom Over-the-Iframe YouTube Controls:** Per §7.3, `YT.Player` keeps native `controls: 1` enabled with a read-only mirrored progress strip below the stage rather than intercepting pointer events over the iframe.
- **Real Live Telegram Account Sign-In & Channel Download E2E:** Real phone + SMS/OTP + 2FA interactive GramJS verification requires live `TELEGRAM_API_ID` / `TELEGRAM_API_HASH` and a real phone number; offline automated tests verified the Demo Channel flow (`scripts/test-telegram.cjs`), UI state machine, IPC validation, and `safeStorage` encryption path instead.
- **NSIS Installer Interactive Execution:** Packaged unpacked build (`--dir`) verified automatically; `release\win-unpacked\RUDRAX.exe` should be rebuilt after closing any running RUDRAX desktop window.
- **Code Signing (`CSC_LINK`):** Unsigned build (`signing is skipped` by `electron-builder` because no Authenticode certificate is configured).
