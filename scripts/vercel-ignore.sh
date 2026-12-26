#!/bin/sh
# Vercel ignoreCommand: exit 0 to skip the build, exit 1 to build.
ROOT=$(git rev-parse --show-toplevel 2>/dev/null) || exit 1
[ -n "$ROOT" ] || exit 1
BASE="${VERCEL_GIT_PREVIOUS_SHA:-}"
if [ -n "$BASE" ]; then
  git -C "$ROOT" rev-parse --verify --quiet "${BASE}^{commit}" >/dev/null 2>&1 || exit 1
  PREV="$BASE"
elif git -C "$ROOT" rev-parse --verify --quiet "HEAD^" >/dev/null 2>&1; then
  PREV="HEAD^"
else
  exit 1
fi
HEAD_SHA=$(git -C "$ROOT" rev-parse --verify --quiet HEAD 2>/dev/null) || exit 1
PREV_SHA=$(git -C "$ROOT" rev-parse --verify --quiet "$PREV" 2>/dev/null) || exit 1
[ -n "$HEAD_SHA" ] && [ -n "$PREV_SHA" ] || exit 1
[ "$PREV_SHA" != "$HEAD_SHA" ] || exit 1
FILES=$(git -C "$ROOT" diff --name-only "$PREV" HEAD 2>/dev/null) || exit 1
[ -n "$FILES" ] || exit 1
git -C "$ROOT" diff --quiet "$PREV" HEAD -- . ':!*.md' ':!docs/**' ':!screenshots/**' ':!LICENSE' ':!.github/**' 2>/dev/null
[ $? -eq 0 ] && exit 0
exit 1
