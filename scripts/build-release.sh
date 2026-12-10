#!/usr/bin/env bash
# DiLinkedOff release build (signed with the private release keystore).
#
# Signing material lives OUTSIDE the repo and is never committed:
#   ~/.dilinkedoff/dilinkedoff-release.keystore
#   ~/.dilinkedoff/signing.env   (exports RELEASE_KEYSTORE_FILE / _PASSWORD /
#                                 RELEASE_KEY_ALIAS / RELEASE_KEY_PASSWORD,
#                                 which app-client and app-server read)
# Override the env file location with DILINKEDOFF_SIGNING_ENV=/path/to/signing.env.
#
# Building :app-client:assembleRelease also builds app-server-release.apk and
# embeds it, so the phone and car APKs carry the same signature.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SIGNING_ENV="${DILINKEDOFF_SIGNING_ENV:-$HOME/.dilinkedoff/signing.env}"

if [[ ! -f "$SIGNING_ENV" ]]; then
  echo "Signing env not found: $SIGNING_ENV" >&2
  echo "Restore it (and the keystore) from your backup, or set DILINKEDOFF_SIGNING_ENV." >&2
  exit 1
fi
# shellcheck source=/dev/null
source "$SIGNING_ENV"

if [[ ! -f "${RELEASE_KEYSTORE_FILE:-}" ]]; then
  echo "Keystore not found: ${RELEASE_KEYSTORE_FILE:-<unset>}" >&2
  exit 1
fi

cd "$ROOT"
./gradlew :app-client:assembleRelease "$@"

echo
echo "Phone APK (car APK embedded inside):"
echo "  $ROOT/app-client/build/outputs/apk/release/app-client-release.apk"
echo "Car APK (for manual adb install):"
echo "  $ROOT/app-server/build/outputs/apk/release/app-server-release.apk"
