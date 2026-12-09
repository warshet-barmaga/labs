#!/usr/bin/env bash
# Runs once when a lab workspace is created: prepares the starting tree and says what to do next.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TREE="$ROOT/labs/lesson-03/lab-1/warsha-deploy"

# the project tree the lesson uses, same shape the video builds
if [ ! -d "$TREE/app" ]; then
  mkdir -p "$TREE/app" "$TREE/config" "$TREE/logs" "$TREE/scripts"
  printf 'APP_ENV=dev\n' > "$TREE/.env.example"
  printf 'logs/\n' > "$TREE/.gitignore"
fi

echo
echo "ورشة البرمجة: الـworkspace جاهز."
echo "المجلد الحالي: $PWD"
echo "مجلد المشروع: warsha-deploy (فيه app وconfig وlogs وscripts و.env.example مخفي)"
echo "جرّب: pwd · ls · ls -a · cd app · cd .. · history"
echo "Docker شغال جوه الـworkspace: docker run --rm hello-world"
echo
