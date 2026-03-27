#!/bin/bash
# Exo package: Update BMAD Method in the current workspace
#
# Uses the official BMAD quick-update which preserves user modifications
# and only updates core + module files that haven't been changed.

set -e

BMAD_VERSION="6.0.3"
WORKSPACE_DIR="${EXO_WORKSPACE_PATH:-$PWD}"

echo "Updating BMAD Method to v${BMAD_VERSION} in ${WORKSPACE_DIR}..."

# Run BMAD update (preserves user modifications)
npx "bmad-method@${BMAD_VERSION}" update \
  --directory "${WORKSPACE_DIR}" \
  --yes

echo "BMAD Method updated to v${BMAD_VERSION}."
