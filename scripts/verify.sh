#!/usr/bin/env bash
set -euo pipefail

echo "[1/6] Checking required project files..."
for f in index.html style.css script.js sw.js manifest.json sync-docs.js AGENTS.md PRD.md TASKS.md; do
  test -f "$f" || { echo "MISSING FILE: $f"; exit 1; }
done

echo "[2/6] Validating JavaScript syntax..."
node --check script.js
node --check sw.js
node --check sync-docs.js

echo "[3/6] Validating CSS structure & touch target rules..."
node -e '
const fs = require("fs");
const css = fs.readFileSync("style.css", "utf8");

// Strip CSS comments before checking braces
const stripped = css.replace(/\/\*[\s\S]*?\*\//g, "");
let depth = 0;
for (let i = 0; i < stripped.length; i++) {
  if (stripped[i] === "{") depth++;
  else if (stripped[i] === "}") depth--;
  if (depth < 0) {
    console.error("CSS Syntax Error: unexpected closing brace }");
    process.exit(1);
  }
}
if (depth !== 0) {
  console.error(`CSS Syntax Error: ${depth} unclosed brace(s) {`);
  process.exit(1);
}

// Check essential v2.0 UX rules
if (!css.includes(":root")) {
  console.error("CSS Error: missing :root variables block");
  process.exit(1);
}
if (!/min-height:\s*56px/.test(stripped)) {
  console.error("UX Gate Error: min-height: 56px touch target rule missing in style.css");
  process.exit(1);
}
console.log("CSS braces balanced & 56px touch target rule verified.");
'

echo "[4/6] Checking Service Worker (sw.js) cache version & asset precache..."
node -e '
const fs = require("fs");
const sw = fs.readFileSync("sw.js", "utf8");

const cacheMatch = sw.match(/(?:const|let|var)\s+[A-Z0-9_]*CACHE[A-Z0-9_]*\s*=\s*["\x27]([^"\x27]+)["\x27]/i);
if (!cacheMatch) {
  console.error("SW Error: No CACHE_NAME constant found in sw.js");
  process.exit(1);
}

const cacheName = cacheMatch[1];
if (/v1(\.0)?$/i.test(cacheName)) {
  console.error(`SW Error: Cache version "${cacheName}" is still on v1; bump to v2+ for UX overhaul.`);
  process.exit(1);
}

const requiredAssets = ["index.html", "style.css", "script.js", "manifest.json"];
for (const asset of requiredAssets) {
  if (!sw.includes(asset)) {
    console.error(`SW Error: Core asset "${asset}" not referenced in sw.js`);
    process.exit(1);
  }
}
console.log(`Service Worker cache verified: "${cacheName}"`);
'

echo "[5/6] Checking HTML-to-JS app.* handler & critical DOM ID integrity..."
node -e '
const fs = require("fs");
const html = fs.readFileSync("index.html", "utf8");
const js = fs.readFileSync("script.js", "utf8");

const requiredIds = [
  "app", "bgm-toggle", "main-menu", "menu-score",
  "multiplayer-screen", "mp-top", "mp-bottom", "mp-feedback",
  "shop-screen", "shop-content", "shop-score",
  "locker-screen", "locker-content", "locker-score",
  "daily-screen", "daily-content", "daily-score",
  "game-screen", "game-title", "game-content", "score",
  "feedback-overlay", "feedback-message", "next-btn",
  "notif-overlay", "notif-message", "install-popup"
];
for (const id of requiredIds) {
  if (!html.includes(`id="${id}"`)) {
    console.error("Missing required DOM id in index.html:", id);
    process.exit(1);
  }
}

const handlerMatches = [...html.matchAll(/onclick="app\.([a-zA-Z0-9_]+)\(/g)].map(m => m[1]);
const uniqueHandlers = [...new Set(handlerMatches)];
for (const fn of uniqueHandlers) {
  const regex = new RegExp(`\\b${fn}\\s*[:(]`);
  if (!regex.test(js)) {
    console.error(`Handler app.${fn}() referenced in index.html not found in script.js`);
    process.exit(1);
  }
}
if (!html.includes("startMultiplayer(4)") || !/\binitMpSnakesAndLadders\s*\(/.test(js)) {
  console.error("Missing Multiplayer 4 (Ular Tangga Logika) binding or initMpSnakesAndLadders()");
  process.exit(1);
}
console.log(`Verified ${requiredIds.length} DOM IDs, ${uniqueHandlers.length} app.* handlers, and MP4.`);
'

echo "[6/6] Running sync-docs.js check..."
node sync-docs.js
test -f LISTGAMES.md

echo "ALL CHECKS PASSED"
