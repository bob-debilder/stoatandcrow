#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
REPO=bob-debilder/stoatandcrow
if ! command -v gh >/dev/null; then echo "GitHub CLI (gh) is required."; exit 1; fi
if [[ "$(gh api user --jq .login)" != "bob-debilder" ]]; then
  echo "Sign in to the bob-debilder GitHub account first."; exit 1
fi
# Stop on an existing repository rather than overwriting any content.
if gh repo view "$REPO" >/dev/null 2>&1; then
  echo "$REPO already exists. Stop and inspect it before publishing."; exit 1
fi
if [[ -e .git ]]; then echo "Existing Git metadata found; stop to avoid overwriting it."; exit 1; fi
git init -b main
git add .
git commit -m "Create Stoat & Crow website and publish Brewer's Handbook"
gh repo create "$REPO" --public --source=. --remote=origin --description "Stoat & Crow Brewing Co. — Brewer’s Handbook"
git push -u origin main
if ! gh api --method POST "repos/$REPO/pages" -f build_type=workflow >/dev/null; then
  echo "Set Settings > Pages > Source to GitHub Actions at https://github.com/$REPO/settings/pages, then run the workflow manually."
  exit 1
fi
gh workflow run publish.yml --repo "$REPO" --ref main
echo "Publication started: https://github.com/$REPO/actions"
echo "Next: configure the custom domain under Settings > Pages; DNS is not modified by this script."
