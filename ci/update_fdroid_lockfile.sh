#!/bin/bash
# Regenerates packages/smooth_app/pubspec-fdroid.lock from pubspec.lock.
#
# F-Droid removes the packages that are not free from pubspec.yaml, and then
# runs "flutter pub get --enforce-lockfile" with that file.
set -e

# So that users can run this script from anywhere and it will work as expected.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" >/dev/null && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"
cd "$REPO_DIR"

# Works on a copy, so that only pubspec-fdroid.lock changes.
TEMP_DIR="$(mktemp -d)"
trap 'rm -r "$TEMP_DIR"' EXIT
git ls-files '*pubspec.yaml' packages/smooth_app/pubspec.lock | tar -cf - -T - | tar -xf - -C "$TEMP_DIR"

# Same filter as in the F-Droid recipe:
# https://gitlab.com/fdroid/fdroiddata/-/blob/master/metadata/openfoodfacts.github.scrachx.openfood.yml
grep -v -E 'ml_kit|apple_|google_play' packages/smooth_app/pubspec.yaml > "$TEMP_DIR/packages/smooth_app/pubspec.yaml"

# Starts from pubspec.lock, so that the versions remain the same.
(cd "$TEMP_DIR/packages/smooth_app"; flutter pub get)
cp "$TEMP_DIR/packages/smooth_app/pubspec.lock" packages/smooth_app/pubspec-fdroid.lock
