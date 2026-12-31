#!/usr/bin/env bash
# Compare the two upstream snapshots so local edits never trigger an alert.
set -euo pipefail
cd "$(dirname "$0")/.."
pin=$(cat docs/mattpocock-skills/revision)
[[ $pin =~ ^[0-9a-f]{40}$ ]] || { echo "Invalid Matt Pocock revision" >&2; exit 2; }

repo=$(mktemp -d)
trap 'rm -rf "$repo"' EXIT
git init --bare -q "$repo"
git -C "$repo" fetch -q --depth=1 --no-tags https://github.com/mattpocock/skills.git \
  "$pin:refs/heads/pinned" refs/heads/main:refs/heads/latest
latest=$(git -C "$repo" rev-parse latest)
echo "Comparing $pin with $latest"
git -C "$repo" diff --exit-code --name-status pinned latest -- skills/engineering LICENSE
