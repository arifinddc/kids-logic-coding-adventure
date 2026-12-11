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
