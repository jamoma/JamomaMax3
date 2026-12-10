#!/bin/bash
# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
#
# Signs and notarises the macOS binaries of a Jamoma package (used by .github/workflows/release.yml).
#
#   scripts/sign-macos.sh sign <Jamoma folder>
#       Signs support/*.dylib, then every .mxo in extensions/ and externals/, with the Developer ID in SIGN_IDENTITY,
#       a secure timestamp and the hardened runtime (inside out, no --deep), and verifies each.
#   scripts/sign-macos.sh notarize <zip> <log file>
#       Sends the zip to Apple's notary service (APPLE_ID, APPLE_TEAM_ID, APPLE_APP_PASSWORD), waits, writes the notary log,
#       and fails unless the status is "Accepted".
#   scripts/sign-macos.sh staple <Jamoma folder>
#       Staples the ticket to every .mxo that stapler accepts and lists which ones it did not (Gatekeeper then checks online).
#
# SIGN_KEYCHAIN may name the keychain holding the identity.
set -euo pipefail

command=${1:?usage: sign-macos.sh sign|notarize|staple ...}

sign_item() {
    local item=$1
    local keychain_args=()
    if [ -n "${SIGN_KEYCHAIN:-}" ]; then keychain_args=(--keychain "$SIGN_KEYCHAIN"); fi
    # ${a[@]+...}: an empty array is "unbound" under set -u in macOS's bash 3.2
    codesign --force --timestamp --options runtime ${keychain_args[@]+"${keychain_args[@]}"} -s "$SIGN_IDENTITY" "$item"
    codesign --verify --strict "$item"
}

case "$command" in
sign)
    package=${2:?usage: sign-macos.sh sign <Jamoma folder>}
    : "${SIGN_IDENTITY:?set SIGN_IDENTITY to the Developer ID Application identity}"
    shopt -s nullglob
    for item in "$package"/support/*.dylib "$package"/extensions/*.mxo "$package"/externals/*.mxo; do
        sign_item "$item"
    done
    ;;
notarize)
    zip=${2:?usage: sign-macos.sh notarize <zip> <log file>}
    log=${3:?usage: sign-macos.sh notarize <zip> <log file>}
    : "${APPLE_ID:?}" "${APPLE_TEAM_ID:?}" "${APPLE_APP_PASSWORD:?}"
    # notarytool may exit non-zero on a rejection: keep its answer, so the log can still be fetched.
    result=$(xcrun notarytool submit "$zip" --apple-id "$APPLE_ID" --team-id "$APPLE_TEAM_ID" --password "$APPLE_APP_PASSWORD" \
        --wait --output-format json) || true
    echo "$result"
    id=$(python3 -c 'import json,sys; print(json.loads(sys.argv[1]).get("id", ""))' "$result" 2>/dev/null) || id=""
    status=$(python3 -c 'import json,sys; print(json.loads(sys.argv[1]).get("status", ""))' "$result" 2>/dev/null) || status=""
    if [ -z "$id" ]; then
        echo "Notarisation was not submitted (no submission id in the answer above)" >&2
        exit 1
    fi
    xcrun notarytool log "$id" --apple-id "$APPLE_ID" --team-id "$APPLE_TEAM_ID" --password "$APPLE_APP_PASSWORD" "$log" || true
    if [ "$status" != "Accepted" ]; then
        echo "Notarisation ended with status $status (see $log)" >&2
        exit 1
    fi
    ;;
staple)
    package=${2:?usage: sign-macos.sh staple <Jamoma folder>}
    shopt -s nullglob
    for item in "$package"/extensions/*.mxo "$package"/externals/*.mxo; do
        if ! xcrun stapler staple -q "$item" >/dev/null 2>&1; then
            echo "not stapled: $(basename "$item")"
        fi
    done
    ;;
*)
    echo "unknown command: $command" >&2
    exit 2
    ;;
esac
