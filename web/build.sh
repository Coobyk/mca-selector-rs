#!/usr/bin/env bash
set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
site="$root/dist"
rm -rf "$site"
mkdir -p "$site/app"
cp "$root/web/"{index.html,style.css,icon.svg,mca-selector.png,_redirects} "$site/"
cp -R "$root/web/assets" "$site/assets"
cp "$root/web/app-redirect.html" "$site/app/index.html"
