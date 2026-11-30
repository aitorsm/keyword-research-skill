#!/usr/bin/env bash
# Removes the skill that install.sh copied. It touches nothing else.
set -euo pipefail

TARGET_DIR="${HOME}/.claude/skills/keyword-research"

if [ ! -e "${TARGET_DIR}" ]; then
    echo "Nothing to remove."; exit 0
fi
if [ ! -f "${TARGET_DIR}/.installed-by-keyword-research-skill" ]; then
    echo "✗ ${TARGET_DIR} was not installed by this repository. Nothing was changed."; exit 1
fi
rm -rf "${TARGET_DIR}"
echo "✓ Removed ${TARGET_DIR}"
