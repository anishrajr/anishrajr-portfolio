#!/bin/bash
# Publish the site to anishrajr.com (Cloudflare Pages project "anishrajr-website").
# Uploads only index.html + the images it uses. Run: bash deploy.sh
set -e
cd "$(dirname "$0")"
OUT=$(mktemp -d)
mkdir -p "$OUT/work"
cp index.html "$OUT/"
grep -o '"work/[a-z0-9-]*\.webp"' index.html | tr -d '"' | sort -u | while read f; do cp "$f" "$OUT/work/"; done
WRANGLER_HIDE_BANNER=true npx -y wrangler@latest pages deploy "$OUT" --project-name anishrajr-website --branch main --commit-dirty=true
rm -rf "$OUT"
