#!/bin/sh
set -eu

ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"

RUN_TESTS=1
if [ "${1:-}" = "--skip-tests" ]; then
  RUN_TESTS=0
elif [ "$#" -gt 0 ]; then
  echo "Usage: $0 [--skip-tests]" >&2
  exit 2
fi

tracked_ignored="$(git ls-files -ci --exclude-standard)"
if [ -n "$tracked_ignored" ]; then
  echo "Tracked files match local-only ignore rules:" >&2
  echo "$tracked_ignored" >&2
  exit 1
fi

git diff --cached --check

check_pattern() {
  if git grep -n -I -E "$1" -- . ':(exclude)Scripts/check-public.sh'; then
    echo "Forbidden credential or local information pattern found in public files." >&2
    exit 1
  else
    status=$?
    if [ "$status" -gt 1 ]; then
      exit "$status"
    fi
  fi
}

check_pattern '/Users/|/var/folders|gmail\.com|-----BEGIN [A-Z ]*PRIVATE KEY-----|AKIA[0-9A-Z]{16}|github_pat_[A-Za-z0-9_]+|gh[pousr]_[A-Za-z0-9]{20,}|xox[baprs]-[A-Za-z0-9-]+'

LOCAL_DENYLIST=".local-runtime/forbidden-patterns.txt"
if [ -f "$LOCAL_DENYLIST" ]; then
  if git grep -n -I -F -f "$LOCAL_DENYLIST" -- . ':(exclude)Scripts/check-public.sh'; then
    echo "A machine-specific forbidden pattern was found in public files." >&2
    exit 1
  else
    status=$?
    if [ "$status" -gt 1 ]; then
      exit "$status"
    fi
  fi
fi

plutil -lint Sources/UniversalControlReconnect/Info.plist >/dev/null

if [ "$RUN_TESTS" -eq 1 ]; then
  swift test
fi

echo "Public repository checks passed."
