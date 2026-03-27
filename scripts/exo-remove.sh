#!/bin/bash
# Exo package: Remove BMAD Method from the current workspace
#
# Uses the official BMAD uninstall which cleans up:
# - _bmad/ directory (core + modules)
# - IDE commands (.claude/commands/bmad/, .opencode/command/bmad/)
# - Generated configs
# Note: _bmad-output/ (your project artifacts) is NOT removed.

set -e

WORKSPACE_DIR="${EXO_WORKSPACE_PATH:-$PWD}"

echo "Removing BMAD Method from ${WORKSPACE_DIR}..."

npx bmad-method uninstall \
  --directory "${WORKSPACE_DIR}" \
  --yes

echo "BMAD Method removed. Your _bmad-output/ artifacts are preserved."
