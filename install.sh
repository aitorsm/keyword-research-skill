#!/usr/bin/env bash
# Copies the keyword-research skill into ~/.claude/skills/keyword-research.
# It writes nowhere else, installs no package and handles no credentials.
set -euo pipefail

SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" >/dev/null 2>&1 && pwd)"
TARGET_DIR="${HOME}/.claude/skills/keyword-research"

if [ ! -f "${SOURCE_DIR}/plugin/skills/keyword-research/SKILL.md" ]; then
    echo "✗ Run this script from a clone of the repository."; exit 1
fi
if [ -e "${TARGET_DIR}" ] && [ ! -f "${TARGET_DIR}/.installed-by-keyword-research-skill" ]; then
    echo "✗ ${TARGET_DIR} already exists and was not installed by this script. Nothing was changed."; exit 1
fi

rm -rf "${TARGET_DIR}"
mkdir -p "${TARGET_DIR}"
cp -R "${SOURCE_DIR}/plugin/skills/keyword-research/." "${TARGET_DIR}/"
touch "${TARGET_DIR}/.installed-by-keyword-research-skill"

echo "✓ Installed to ${TARGET_DIR}"
if ! command -v apify >/dev/null 2>&1; then
    echo "Next: npm install -g apify-cli, then apify login"
fi
