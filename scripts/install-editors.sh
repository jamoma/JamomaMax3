#!/bin/bash
# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
#
# Installs or updates the editor packages of package/Jamoma/misc/editors for TextMate and Sublime Text (macOS).
#   scripts/install-editors.sh            installs what is missing and updates copies that nobody has changed
#   scripts/install-editors.sh --force    also overwrites a copy that was changed, or that this script did not make
# An editor that has no folder in ~/Library/Application Support is left out. Beside the files of an installed package a record
# (.jamoma-installed) is kept of what was put there: it is how a changed copy is told from an old one.
set -eu

case "$#:${1:-}" in
    0:) force=no ;;
    1:--force) force=yes ;;
    *) echo "usage: $0 [--force]" >&2; exit 2 ;;
esac

root="$(cd "$(dirname "$0")/.." && pwd)"
editors="${JAMOMA_EDITORS:-$root/package/Jamoma/misc/editors}" # the variable is for the tests
support="${HOME:?}/Library/Application Support"
record=".jamoma-installed"
status=0

# The files of a folder with a checksum of each, leaving out the record and what the Finder writes.
list() {
    (cd "$1" && find . -type f ! -name "$record" ! -name .DS_Store -exec shasum {} + | LC_ALL=C sort -k 2)
}

# install <editor> <its folder> <package to install> <folder to install it as>
install() {
    editor="$1" home="$2" from="$3" to="$4"
    if [ ! -d "$home" ]; then
        echo "$editor: not found, left out"
        return 0
    fi
    if [ ! -d "$from" ]; then
        echo "$editor: there is no package at $from"
        status=1
        return 0
    fi
    wanted="$(list "$from")"
    done_="installed"
    if [ -e "$to" ]; then
        present="$(list "$to")"
        if [ "$present" = "$wanted" ]; then
            printf '%s\n' "$wanted" > "$to/$record"
            echo "$editor: up to date"
            return 0
        fi
        if [ "$force" = no ] && { [ ! -f "$to/$record" ] || [ "$present" != "$(cat "$to/$record")" ]; }; then
            echo "$editor: NOT updated. The installed copy was changed, or was not installed by this script:"
            echo "    $to"
            echo "    Run again with --force to overwrite it."
            status=1
            return 0
        fi
        rm -rf -- "${to:?}"
        done_="updated"
    fi
    mkdir -p "$(dirname "$to")"
    cp -R "$from" "$to"
    printf '%s\n' "$wanted" > "$to/$record"
    echo "$editor: $done_"
}

install "TextMate" "$support/TextMate" "$editors/textmate/Jamoma.tmbundle" "$support/TextMate/Pristine Copy/Bundles/Jamoma.tmbundle"
install "Sublime Text" "$support/Sublime Text/Packages" "$editors/sublime/Jamoma" "$support/Sublime Text/Packages/Jamoma"

if [ -d "$support/TextMate/Bundles/Jamoma.tmbundle" ]; then
    echo "TextMate: you have changes of your own to this bundle (made in its bundle editor); they stay and come before the installed files."
fi
echo "If TextMate or Sublime Text does not show a change, quit it and open it again."
exit "$status"
