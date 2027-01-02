#!/bin/bash
set -e

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <test_file_relative_to_packages_smooth_app> [flutter test args...]"
  echo "Example: $0 test/pages/prices/prices_cards_test.dart"
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" >/dev/null && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"
APP_DIR="$REPO_DIR/packages/smooth_app"

if command -v fvm >/dev/null 2>&1; then
  FLUTTER_CMD=(fvm flutter)
  if [[ -z "${FLUTTER_ROOT:-}" ]] && [[ -d "$REPO_DIR/.fvm/flutter_sdk" ]]; then
    FLUTTER_ROOT="$(cd "$REPO_DIR/.fvm/flutter_sdk" && pwd -P)"
    export FLUTTER_ROOT
  fi
else
  FLUTTER_CMD=(flutter)
  if [[ -z "${FLUTTER_ROOT:-}" ]] && command -v flutter >/dev/null 2>&1; then
    FLUTTER_ROOT="$(cd "$(dirname "$(command -v flutter)")/.." && pwd)"
    export FLUTTER_ROOT
  fi
fi

cd "$APP_DIR"
"${FLUTTER_CMD[@]}" gen-l10n
"${FLUTTER_CMD[@]}" test --update-goldens "$@"
