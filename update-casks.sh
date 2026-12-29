#!/bin/bash
# Points each cask at its app's latest GitHub release.
set -euo pipefail
cd "$(dirname "$0")"

for cask in Casks/*.rb; do
  repo="goerwin/$(basename "$cask" .rb)"
  release=$(gh api "repos/$repo/releases/latest" \
    --jq '"\(.tag_name) \(.assets[] | select(.name | endswith(".dmg")) | .digest)"')
  if [[ ! "$release" =~ ^v([0-9]+\.[0-9]+\.[0-9]+)\ sha256:([0-9a-f]{64})$ ]]; then
    echo "$repo: unexpected release '$release'" >&2
    exit 1
  fi
  perl -pi -e "s/^  version \".*\"/  version \"${BASH_REMATCH[1]}\"/; s/^  sha256 \".*\"/  sha256 \"${BASH_REMATCH[2]}\"/" "$cask"
done
