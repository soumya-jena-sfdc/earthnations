#!/usr/bin/env bash
# Deploy this repo to a new or existing Heroku app (Salesforce PaaS).
# Prerequisites: https://devcenter.heroku.com/articles/heroku-cli
# 1) heroku login
# 2) ./scripts/deploy-heroku.sh <unique-app-name>
set -euo pipefail

APP_NAME="${1:-}"
if [[ -z "$APP_NAME" ]]; then
  echo "Usage: $0 <unique-heroku-app-name>" >&2
  echo "Example: $0 my-restnation-2026" >&2
  exit 1
fi

if ! command -v heroku &>/dev/null; then
  echo "Install the Heroku CLI, then: heroku login" >&2
  exit 1
fi

if ! heroku whoami &>/dev/null; then
  echo "Not logged in. Run: heroku login" >&2
  exit 1
fi

REMOTE="heroku-${APP_NAME//[^a-zA-Z0-9-]/-}"

if heroku apps:info -a "$APP_NAME" &>/dev/null; then
  echo "App '$APP_NAME' already exists. Setting git remote '$REMOTE'..."
  git remote remove "$REMOTE" 2>/dev/null || true
  heroku git:remote -a "$APP_NAME" -r "$REMOTE"
else
  echo "Creating app '$APP_NAME'..."
  heroku create "$APP_NAME" -r "$REMOTE" || { echo "Create failed. Is the name available? https://dashboard.heroku.com/apps" >&2; exit 1; }
fi

echo "Pushing to Heroku (installs dependencies on the platform)..."
MAIN_BRANCH="$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo main)"
git push "$REMOTE" "$MAIN_BRANCH:main" || git push "$REMOTE" "$MAIN_BRANCH:master"

echo "Done. Data API: https://${APP_NAME}.herokuapp.com/all"
heroku open -a "$APP_NAME" 2>/dev/null || true
