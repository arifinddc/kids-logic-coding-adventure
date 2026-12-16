# TASKS — Vertical-Slice Implementation Plan

## Slice 0: Harness & Baseline Audit (Pre-Coding)
- [x] Bootstrap external workflow skills if `npx` is available (skip gracefully if unavailable):
  ```bash
  npx -y skills@latest add mattpocock/skills --agent antigravity --skill grill-with-docs --skill grilling --skill domain-modeling -y
  npx -y skills@latest add DietrichGebert/ponytail --agent antigravity --skill ponytail -y
  npx -y skills@latest add JuliusBrussee/caveman --agent antigravity --skill caveman -y
  npx -y skills@latest add humanlayer/skills --agent antigravity --skill show-me -y
  ```
- [x] Inspect `style.css`, `script.js`, `sw.js`, and `sync-docs.js` completely before editing.
- [x] Run `chmod +x scripts/verify.sh && bash scripts/verify.sh` to confirm baseline passes.

## Slice 1: Child-Friendly Design System & 3-Zone Menu (`index.html`, `style.css`)
- [x] Upgrade CSS variables in `style.css` with high-contrast kid-friendly palette, chunky 3D button borders (`:active` press physics), and >= 56px touch targets.
- [x] Reorganize the 12 game buttons in `index.html` into 3 thematic zones while keeping exact `onclick="app.startGame(1..12)"` bindings and existing DOM IDs (`#main-menu`, `#game-screen`, `#multiplayer-screen`, `#shop-screen`, `#locker-screen`, `#daily-screen`).
- [x] Run `bash scripts/verify.sh` and inspect mobile portrait viewport (`390x844`).

## Slice 2: Companion Mascot & Juicy Feedback (`index.html`, `style.css`, `script.js`)
- [x] Add Companion Mascot HUD widget to `#main-menu` and `#game-screen` synced with the active skin in `localStorage`.
- [x] Implement mascot states (`idle`, `thinking` after 10s idle timer, `happy`, `encourage`) with short child-friendly speech bubbles.
- [x] Add floating star reward animation (`+⭐`) flying to `#score` and Gacha chest anticipation shake + rarity burst animation.
- [x] Run `bash scripts/verify.sh` and verify `localStorage` backward compatibility.

## Slice 3: Tactile Audio, Haptics & Visual Onboarding (`script.js`, `style.css`)
- [x] Wire Web Audio API micro-SFX (tap pop, hint chime, gacha drumroll) and `navigator.vibrate` to interactive controls (respecting `#bgm-toggle` mute state).
- [x] Add lightweight 3-second animated visual pointer/demo cue at the start of mini-games to minimize text reading for kids.
- [x] Run `bash scripts/verify.sh`.

## Slice 4: PWA Cache Bump & Release Verification (`sw.js`, `LISTGAMES.md`)
- [x] Bump cache version string in `sw.js` so installed PWAs on kids' devices fetch the new UX immediately.
- [x] Run `node sync-docs.js` to ensure `LISTGAMES.md` stays in sync with `script.js`.
- [x] Run `bash scripts/verify.sh` and verify clean `git status` / GitHub Workflow readiness.

---

## v2.1: Harness Hardening + Ular Tangga Logika + Visual Polish

### Slice 0: Persistent Agent Harness Hardening
- [x] Sync `.gemini/GEMINI.md` and `.cursorrules` to `AGENTS.md`.
- [x] Update `.agents/skills/ux-polish/SKILL.md` and create `.agents/skills/multiplayer-board/SKILL.md`.
- [x] Update `.github/workflows/static.yml` to run `bash scripts/verify.sh` before deploy.
- [x] Update `PRD.md`, `GLOSSARY.md`, `TASKS.md`, and `todolist.md` for v2.1.

### Slice 1: Multiplayer Mode 4 — 🐍🪜 Ular Tangga Logika (`index.html`, `style.css`, `script.js`)
- [x] Add 4th multiplayer button `app.startMultiplayer(4)` (`🐍 4. Ular Tangga Logika`) in `index.html`.
- [x] Implement `5x6` (30 tiles) responsive board with SVG `cubic-bezier` snakes & ladders, turn-based dual-side dice roll, step-by-step hop animation, Ladder Logic Boost, and 5s Snake Logic Shield.

### Slice 2: Visual, Animation & UX Polish (`style.css`, `script.js`)
- [x] Smooth screen transitions, refined menu cards/badges, instant `:active` + micro-SFX feedback, and mobile portrait (`390x844`) legibility.

### Slice 3: Verification, PWA Cache Bump & Sync Docs (`sw.js`, `scripts/verify.sh`, `README.md`, `todolist.md`)
- [x] Bump `sw.js` cache to `kids-coding-v5`.
- [x] Run `node sync-docs.js` and `bash scripts/verify.sh` (`ALL CHECKS PASSED`).
- [x] Update `README.md` and `todolist.md`, then commit and push to `origin main`.

---

## v2.2: `ui-ux-pro-max` Anti-AI-Slop & MP1/MP2 Overhaul

### Slice 0: Install `ui-ux-pro-max` & Guardrails
- [x] Install `nextlevelbuilder/ui-ux-pro-max-skill` into workspace.
- [x] Add Anti-AI-Slop & Kid-Tactile Craft rules to `.agents/skills/ux-polish/SKILL.md` and `AGENTS.md`.

### Slice 1: Overhaul 🤖 Tarik Tambang Logika (`app.startMultiplayer(2)`)
- [x] Dedicated `#tug-arena-center` physical rope track without label overlap.
- [x] Framed challenge cards with emoji math, comparison, pattern, 2x Streak Super Pull, and 1s freeze penalty.

### Slice 2: Overhaul 🏎️ Balapan Koding (`app.startMultiplayer(1)`)
- [x] 6-tile numbered race track with smooth car glide (`cubic-bezier`).
- [x] Interactive command blocks (`⬆️ MAJU`, `↪️ LOMPAT`, `⚡ TURBO`) + 0.8s spin-out penalty.

### Slice 3: PWA Cache Bump & Release Verification
- [x] Bump `sw.js` cache to `kids-coding-v6`.
- [x] Update `PRD.md`, `TASKS.md`, and `README.md`.
- [x] Run `bash scripts/verify.sh` (`ALL CHECKS PASSED`) and push to `origin main`.
