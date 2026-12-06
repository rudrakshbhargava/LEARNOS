# RUDRAX

> **Your knowledge. Your pace. Your space.**

A local-first Electron + React + TypeScript + SQLite desktop learning workspace for focused Computer Science study. Built with a clean Swiss typographic dark-first design system, structured course playback with continuous progress tracking, a dedicated Learning Analytics hub, a timed Focus Session workspace with official YouTube ambient audio, a Stacks & Queues guided learning module, a Monaco Java IDE & Practice Studio, a 694-question DSA tracker, and a PDF/notes library.

---

## Key Modules & Features

- **Swiss Minimal Home (`/`) & Slim Navigation Shell:** Compact `36px` top command bar (`Ctrl+K`), auto-hide or pinned left navigation rail (`Ctrl+B`), Primary Focus resume block, 3-column Quick Resume strip (`Coding`, `Aptitude`, `Last Document`), and non-redundant course shelves.
- **Learn DSA (`/learn`):** All 15 DSA chapters (`Chapter 01` Introduction through `Chapter 15` Greedy) indexed with verified links to [Hello Algo](https://www.hello-algo.com/en/), reading status persistence (`Not started` / `In progress` / `Done`), `Continue where you left off`, offline original Concept Cheat Sheets (Big-O & key invariants), 15-question offline Quick Quiz, sandboxed `<webview>` / framing check with external browser fallback, and `"Study then Focus"` transition.
  - **Attribution & License Notice:** External chapter links reference `Hello Algo by krahets (CC BY-NC-SA 4.0)` with zero scraped prose, code snippets, or illustrations. Keep RUDRAX non-commercial/personal unless relicensed.
- **Focus Session (`/focus`):** Drift-free countdown timer (`15m`, `25m`, `50m`, `90m`, custom `1–240m`), topic tagging, and cross-route persistence (`FocusSessionContext` + mini dock).
- **Courses & Progress Engine (`/courses`, `/courses/:id/learn`):** Watch-time weighted completion tracking (`src/lib/progressEngine.ts`, `v5_cinematic_progress_engine`), Theater mode, native YouTube controls + read-only mirrored progress bar, virtualized lesson rail, and ad-blocking `security.ts`.
- **Learning Analytics (`/learning`, `/analytics`):** Dedicated KPI telemetry (`Focus Today`, inline `Daily Goal`, `Daily Streak`, `DSA Mastery`, `Recall FSRS`), 7-day weekly bar trend, 7-day study mix, and 53-week SQLite consistency matrix.
- **Practice Studio, DSA Sheet, Library, Notes, Flashcards, Planner & AI Studio:** Built-in Monaco Java IDE (`JDK 21`), LeetCode/GFG/Codeforces/CodeChef/IndiaBIX sandboxed webviews, 694-question DSA workbook tracker, PDF/EPUB/DOCX reader, TipTap notes, FSRS flashcards, planner schedule, and encrypted multi-provider AI drawer (`Ctrl+J`).

---

## Centralized Config (`src/config/studyResources.ts`)

All external DSA curriculum links and original concept summaries are managed in one file (`DSA_CHAPTERS`, `DSA_CURRICULUM_META`).

---

## Project Structure

```text
electron/main/           # Electron main process, SQLite migrations, IPC & security CSP/ad-blocking
electron/preload/        # ContextBridge typed API surface (`window.learnos`)
src/config/              # Centralized DSA curriculum links & metadata
src/context/             # AppContext, FocusSessionContext
src/lib/                 # Pure engines: progressEngine, focusTimer, learnProgress, learnQuizData
src/components/          # AppShell, ErrorBoundary, GlassVideoPlayer, CinematicCourseRow
src/pages/               # Home, FocusSession, LearnStacksQueues, MyLearning, Courses, Practice, DSA, etc.
tests/                   # Automated unit tests (`node --test` / `tsx --test`)
scripts/                 # End-to-end Playwright Electron verification & contrast/selector checks
```

---

## Setup & Scripts

```powershell
npm install
npm run typecheck                             # Type-check renderer & Electron main/preload
npm run dev                                   # Launch Electron + Vite dev mode
npm run build                                 # Build production bundles in out/
npx electron-builder --win --dir              # Package unpacked Windows build in release\win-unpacked\
npm run dist                                  # Build NSIS installer & portable exe

# Automated Tests & Verification
node --test tests/progressEngine.test.mjs     # ProgressTracker & course aggregation unit tests
npx tsx --test tests/learnFocus.test.mjs      # FocusTimer & Learn (15 chapters) unit tests
node scripts/check-contrast.mjs               # WCAG AA contrast ratios
node scripts/snapshot-selectors.cjs --verify  # Preserved selector & route audit
node scripts/verify-focus-learn.cjs           # E2E QA: Learn (15 chapters), Focus Timer & dark mode audit
node scripts/verify-cinematic-v2.cjs          # Responsive overflow, progress E2E & 20-cycle stability
```

---

## Known Limitations

- **Hello Algo Framing:** Some hosts rate-limit bare automated requests or set `X-Frame-Options`; inside Electron, sections open in an isolated `<webview partition="persist:hello-algo">` and automatically degrade to `"Open in External Browser"` if blocked or offline.
- **Signing:** Desktop packaging produces unsigned binaries when no `CSC_LINK` Authenticode certificate is configured.

See [`SETUP.md`](./SETUP.md) for optional OAuth / AI / Telegram credentials setup and [`docs/progress-engine.md`](./docs/progress-engine.md) for playback progress internals.
