#!/usr/bin/env bash
set -euo pipefail

# Collet Public Skills Repo Publisher
# Run this script manually from inside ops/collet-skills/ when ready to publish to GitHub & index on skills.sh.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

REPO_URL="https://github.com/TheVishalKumar369/collet-skills.git"

echo "==> Verifying zero .ts/.js source files before git push..."
if find . -maxdepth 5 \( -name "*.ts" -o -name "*.tsx" -o -name "*.js" -o -name "*.jsx" -o -name "*.mjs" -o -name "*.cjs" \) ! -path "./.git/*" | grep -q .; then
  echo "ERROR: Found forbidden JS/TS files in collet-skills! Aborting."
  exit 1
fi

if [ ! -d ".git" ]; then
  git init -b main
fi

git add -A
if ! git diff --cached --quiet; then
  git commit -m "chore: sync all 100 Collet public skills"
else
  echo "==> Working tree already clean, nothing new to commit."
fi

if git remote get-url origin >/dev/null 2>&1; then
  git remote set-url origin "$REPO_URL"
else
  git remote add origin "$REPO_URL"
fi

echo "==> Pushing to $REPO_URL ..."
git push -u origin main

echo "==> Triggering skills.sh indexing..."
npx -y skills add TheVishalKumar369/collet-skills

echo "==> Done! Public skills repo is live and indexed."
