#!/usr/bin/env bash
set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
app="$root/dist"
mkdir -p "$app/app"
wasm-pack build --release --target web --out-dir "$app/wasm" --out-name mca_selector_web \
    --no-typescript --no-pack --no-gitignore --no-opt "$root/crates/mca-selector-web" --locked
cp "$root/web/"{index.html,style.css,app.js,world-worker.js,zip.js,icon.svg,_redirects} "$app/"
cp "$root/web/app-redirect.html" "$app/app/index.html"
