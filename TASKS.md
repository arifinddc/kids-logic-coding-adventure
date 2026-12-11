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
