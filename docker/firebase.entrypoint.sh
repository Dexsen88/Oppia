#!/usr/bin/env bash
set -e

npm install -g firebase-tools


# Path to Firebase CLI inside the container
FIREBASE="/app/oppia/node_modules/.bin/firebase"

# If we have a prior export, import it on startup
IMPORT_FLAG=""
if [ -d /app/firebase_emulator_cache/auth_export ]; then
  IMPORT_FLAG="--import=/app/firebase_emulator_cache"
fi


# Start the auth emulator, importing if available, and always export on exit
exec $FIREBASE emulators:start \
  --only auth \
  --project=dev-project-id \
  --config=/app/oppia/.firebase_docker.json \
  $IMPORT_FLAG \
  --export-on-exit=/app/firebase_emulator_cache