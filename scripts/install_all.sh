#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VENDOR_DIR="$ROOT_DIR/vendor"
TARGET_DIR="${CODEX_HOME:-$HOME/.codex}/skills"

mkdir -p "$VENDOR_DIR" "$TARGET_DIR"

repos=(
  "innergintel-creative-client-finder-skill creative-client-finder"
  "innergintel-creative-outreach-writer-skill creative-outreach-writer"
  "innergintel-brand-audit-snapshot-skill brand-audit-snapshot"
  "innergintel-creative-offer-builder-skill creative-offer-builder"
  "innergintel-creative-follow-up-tracker-skill creative-follow-up-tracker"
)

for entry in "${repos[@]}"; do
  repo="${entry%% *}"
  skill="${entry##* }"
  url="https://github.com/innergclaw/${repo}.git"
  dir="$VENDOR_DIR/$repo"

  if [ -d "$dir/.git" ]; then
    git -C "$dir" pull --ff-only
  else
    git clone "$url" "$dir"
  fi

  rm -rf "$TARGET_DIR/$skill"
  cp -R "$dir/skill/$skill" "$TARGET_DIR/$skill"
  echo "Installed $skill"
done

echo "InnerG Intel Creative Toolkit installed to $TARGET_DIR"
