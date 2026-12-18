#!/usr/bin/env bash
# Push FixFr to https://github.com/Yajur-Veda/FixFR
# Run from ficfrg directory after sync-to-local.sh

set -euo pipefail

if [ ! -f package.json ]; then
  echo "Run this from the ficfrg project directory."
  exit 1
fi

git init
git branch -M main
git remote remove origin 2>/dev/null || true
git remote add origin https://github.com/Yajur-Veda/FixFR.git
git add -A
git commit -m "Initial FixFr — static civic complaint routing for India" || true
git push -u origin main --force

echo ""
echo "✓ Pushed to https://github.com/Yajur-Veda/FixFR"

if command -v gh >/dev/null 2>&1; then
  echo "Enabling GitHub Pages (workflow build)..."
  gh api --method POST repos/Yajur-Veda/FixFR/pages -f build_type=workflow 2>/dev/null \
    || gh api repos/Yajur-Veda/FixFR/pages -X PUT -f build_type=workflow 2>/dev/null \
    || echo "  ⚠ Could not enable Pages via gh — enable manually: Settings → Pages → GitHub Actions"

  echo "Triggering deploy..."
  gh workflow run "Deploy to GitHub Pages" --ref main 2>/dev/null \
    || echo "  ⚠ Could not trigger deploy — push to main or run workflow manually"
else
  echo ""
  echo "Enable GitHub Pages:"
  echo "  Settings → Pages → Build and deployment → GitHub Actions"
fi

echo ""
echo "Site: https://yajur-veda.github.io/FixFR/"
