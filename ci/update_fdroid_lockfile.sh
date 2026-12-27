#!/bin/bash
# Regenerates packages/smooth_app/pubspec-fdroid.lock from pubspec.lock.
#
# F-Droid removes the packages that are not free from pubspec.yaml, and then
# runs "flutter pub get --enforce-lockfile" with that file.
set -e

# So that users can run this script from anywhere and it will work as expected.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" >/dev/null && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"
cd "$REPO_DIR/packages/smooth_app"

# pubspec.yaml and pubspec.lock are always restored.
BACKUP_DIR="$(mktemp -d)"
cp pubspec.yaml pubspec.lock "$BACKUP_DIR"
trap 'cp "$BACKUP_DIR/pubspec.yaml" "$BACKUP_DIR/pubspec.lock" .; rm -r "$BACKUP_DIR"' EXIT

# Same filter as in the F-Droid recipe:
# https://gitlab.com/fdroid/fdroiddata/-/blob/master/metadata/openfoodfacts.github.scrachx.openfood.yml
grep -v -E 'ml_kit|apple_|google_play' "$BACKUP_DIR/pubspec.yaml" > pubspec.yaml

# Starts from pubspec.lock, so that the versions remain the same.
flutter pub get
cp pubspec.lock pubspec-fdroid.lock
