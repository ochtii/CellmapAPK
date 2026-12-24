#!/usr/bin/env bash
# Holt die APK aus dem in release.json genannten Commit und prüft die Prüfsumme.
set -euo pipefail
version=$(jq -er '.version | select(test("^[0-9]+\\.[0-9]+\\.[0-9]+$"))' release.json)
checksum=$(jq -er '.sha256 | select(test("^[a-f0-9]{64}$"))' release.json)
commit=$(jq -er '.commit | select(test("^[a-f0-9]{40}$"))' release.json)
file="CellDiff-$version.apk"
git fetch --quiet --depth 1 origin "$commit"
git cat-file blob "$commit:$file" > "$file"
echo "$checksum  $file" | sha256sum --check
