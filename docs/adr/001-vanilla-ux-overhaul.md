# ADR 001: Preserve Zero-Build Vanilla PWA Architecture for v2.0 UX Overhaul

## Status
Accepted

## Context
Kids Logic & Coding Adventure is deployed via GitHub Workflow and installed on children's mobile devices as an offline-capable PWA (`sw.js` stale-while-revalidate). The v2.0 goal is to make the UI/UX significantly more interactive, tactile, and visual for children without introducing backend complexity or breaking existing `localStorage` progress.

## Decision
1. Keep 100% Vanilla HTML5, CSS3, and ES6+ JavaScript with zero build tools or external UI frameworks.
2. Achieve "game feel" and interactivity using hardware-accelerated CSS3 keyframe animations (`transform`, `opacity`), Web Audio API procedural SFX, and lightweight DOM particle helpers inside `script.js`.
3. Enforce backward compatibility on all existing `localStorage` keys and `app.*` method signatures.

## Consequences
- **Positive:** Instant deployment on GitHub Pages/Workflow, tiny bundle size, reliable offline caching, zero risk of data loss for existing save files.
- **Negative:** UI components and animations must be cleanly modularized inside `script.js` and `style.css` to avoid monolithic spaghetti code.
