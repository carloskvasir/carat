#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Usage: $0 <target-branch> <app-color>"
  exit 1
fi

TARGET_BRANCH="$1"
TARGET_COLOR="$2"
ENV_FILE=".env"
PID_FILE="tmp/sinatra.pid"

mkdir -p tmp

git checkout "$TARGET_BRANCH"

if [[ -f "$ENV_FILE" ]]; then
  if grep -q '^APP_COLOR=' "$ENV_FILE"; then
    sed -i "s/^APP_COLOR=.*/APP_COLOR=${TARGET_COLOR}/" "$ENV_FILE"
  else
    printf '\nAPP_COLOR=%s\n' "$TARGET_COLOR" >> "$ENV_FILE"
  fi
else
  printf 'APP_COLOR=%s\n' "$TARGET_COLOR" > "$ENV_FILE"
fi

set -a
source "$ENV_FILE"
set +a

if [[ -f "$PID_FILE" ]] && kill -0 "$(cat "$PID_FILE")" 2>/dev/null; then
  kill "$(cat "$PID_FILE")"
  rm -f "$PID_FILE"
fi

nohup bundle exec ruby app.rb > tmp/sinatra.log 2>&1 &
echo $! > "$PID_FILE"

echo "Switched to branch '$TARGET_BRANCH' with APP_COLOR=$TARGET_COLOR"
echo "Sinatra restarted on http://localhost:3000"
