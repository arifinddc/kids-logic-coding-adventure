# Simplicity first
Before proposing a design, recommending infrastructure, or changing code, follow simplicity-first principles (`ponytail` skill if installed). Keep implementations to the simplest build that works completely: pure Vanilla HTML5, CSS3, and ES6+ JavaScript with zero build steps, zero bundlers, and zero external framework dependencies.

# Stay in scope
Read target files (`index.html`, `style.css`, `script.js`, `sw.js`, `manifest.json`) completely before planning or editing. Do not add backend services, user authentication, or unrequested features. Preserve all 12 solo mini-games, 3 multiplayer modes, economy/gacha mechanics, and existing `localStorage` save keys so child progress is never wiped.

# Interview before major changes
Before executing multi-file refactors or changing data schemas, run a focused interview (`grill-with-docs` if installed). Ask one round of questions at a time, and persist agreed terms and decisions in `GLOSSARY.md` and `docs/adr/`.

# Verify before done
A task is complete only when verified against the running application and actual toolchain:
1. Run `bash scripts/verify.sh` (JS syntax check, HTML-to-JS handler integrity check, Service Worker cache version check, and `node sync-docs.js`).
2. Start a local HTTP server (`npx serve .` or `python3 -m http.server 8000`) and verify mobile portrait layout (`390x844`), touch targets (>= 56px), BGM/SFX audio triggers, and offline PWA behavior.
3. If any check fails, fix the root cause and re-run all checks from scratch.

# Report concisely
When finished, follow `show-me` and `caveman` conventions: omit filler text, show visual diffs or file trees, and list every verification command executed alongside its actual output.

# Anti-AI-Slop & Kid-Tactile Craft
- Never use dark-cyberpunk/neon-purple AI slop palettes or heavy glassmorphism blur that hurts child readability.
- Use warm, high-contrast *Tactile Montessori / Toy-Box* palettes, crisp `3px solid` borders, solid 3D shadows without excessive blur, and rounded `Fredoka` typography.
- Never float icons/elements over player labels or without a clear track/container.
