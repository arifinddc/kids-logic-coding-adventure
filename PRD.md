# PRD — Kids Logic & Coding Adventure (v2.0 Interactive Kids UX Overhaul)

## 1. Objective
Transform the existing Vanilla JS Progressive Web App (PWA) into a tactile, expressive, and visually intuitive interactive learning experience for children while keeping the zero-build static architecture intact for GitHub Pages / GitHub Workflow deployment.

## 2. Target Audience & Constraints
- **Primary User:** Young children playing on mobile touchscreens (portrait mode) and tablets.
- **Architecture:** 100% static client-side (`index.html`, `style.css`, `script.js`, `sw.js`, `manifest.json`). No Node build step required in production.
- **Data Persistence:** `localStorage` as-is (single active profile, zero login/cloud backend). Existing save keys MUST remain backward-compatible.

## 3. Core UX Deliverables (v2.0)
1. **Companion Mascot System:**
   - Render the active equipped skin from the Locker inside `#main-menu` and `#game-screen`.
   - Reactive states: `idle` (gentle bounce), `thinking` (triggers after 10s of inactivity with a short visual/emoji hint), `happy` (celebration jump on correct answer), `encourage` (gentle wobble on wrong answer).
2. **Tactile & Juicy Micro-Interactions ("Game Feel"):**
   - Chunky 3D pressable buttons (`min-height: 56px`, physical bottom border depression on `:active`).
   - Floating star reward animation (`+⭐`) flying from the solved puzzle toward `#score` / `#menu-score`.
   - Enhanced Gacha Treasure Chest opening sequence (anticipation shake -> burst glow matching Common/Rare/Epic tier).
3. **Child-Friendly Visual Navigation:**
   - Group the 12 Solo Mini-Games into 3 clear visual zones:
     - **Zone 1: Pulau Logika Dasar** (Games 1–4: Arah, Warna, Matematika, Matriks)
     - **Zone 2: Hutan Pola & Loop** (Games 5–8: Pola Warna, Loop, If-Else, Tangkap Kutu)
     - **Zone 3: Lab Hacker & Biner** (Games 9–12: Fungsi, Pixel Binary, Brankas AND/OR, Mesin Sortir)
   - Keep Multiplayer Split-Screen (2 Players, top screen rotated 180deg) accessible and touch-friendly.
4. **Audio-Visual Synchronization:**
   - Couple Web Audio API 8-bit SFX (pop, chime, chest rumble, fanfare) and haptic vibration (`navigator.vibrate`) with button taps and mascot reactions.

## 4. Explicit Non-Goals (Out of Scope for v2.0)
- No React, Vue, Tailwind CLI, Vite, or Webpack build pipelines.
- No Google OAuth, Firebase, or Supabase cloud sync.
- No multi-account profile switcher.
- No removal or breaking changes to `sync-docs.js` comment annotations in `script.js`.

---

## 5. v2.1 Additions (Harness Hardening & Ular Tangga Logika)
1. **Persistent Agent Harness:**
   - Workspace rules synced in `.gemini/GEMINI.md` and `.cursorrules` pointing to `AGENTS.md`.
   - Skills `.agents/skills/ux-polish/SKILL.md` and `.agents/skills/multiplayer-board/SKILL.md` active.
   - `.github/workflows/static.yml` runs `bash scripts/verify.sh` as a pre-deploy CI gate.
2. **Multiplayer Mode 4 — 🐍🪜 Ular Tangga Logika (2 Players):**
   - `5x6` board grid (tiles 1–30) optimized for portrait mobile (`390x844`) and tablet screens.
   - Turn-based dual-side dice controls with bounce animation, turn glow, and haptic feedback.
   - Smooth SVG `cubic-bezier` snake and ladder overlays.
   - Special tiles: **Ladder Logic Boost** (1-tap quick logic puzzle to climb) & **Snake Logic Shield** (5-second quick logic question to put snake to sleep; wrong/timeout slides down).
   - Step-by-step pawn hop animation and `+⭐` victory reward.
3. **Visual & Motion Polish:**
   - Smooth screen transitions, refined card/badge contrast, instant tactile feedback, and `kids-coding-v5` PWA cache.

---

## 6. v2.2 Additions (`ui-ux-pro-max` Anti-AI-Slop & MP1/MP2 Overhaul)
1. **Anti-AI-Slop & Kid-Tactile Craft:**
   - Enforced warm *Tactile Montessori / Toy-Box* palette, crisp `3px solid` borders, solid 3D shadows, and zero overlapping floating icons.
2. **MP2 Overhaul — 🤖 Tarik Tambang Logika:**
   - Dedicated `#tug-arena-center` divider with physical rope track, red center ribbon, P1/P2 goal zones, and dynamic knot movement (`-100` to `+100`).
   - Framed white challenge cards with 3 question types (emoji math, quantity comparison, color/shape pattern), **2x Streak Super Pull**, and **1s anti-spam freeze** on wrong answers.
3. **MP1 Overhaul — 🏎️ Balapan Koding:**
   - 6-tile numbered asphalt race track (`1..6`, Start 🏁 -> Finish 🏆) with smooth car glide.
   - Interactive command blocks (`⬆️ MAJU`, `↪️ LOMPAT`, `⚡ TURBO` for +2 tiles) matching upcoming track signals, plus 0.8s *spin-out* penalty on wrong command.
4. **PWA Cache:** Bumped to `kids-coding-v6`.
