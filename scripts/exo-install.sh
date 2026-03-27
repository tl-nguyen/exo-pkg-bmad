#!/bin/bash
# Exo package: Install BMAD Method into the current workspace
#
# This delegates to the official BMAD installer (npx bmad-method install)
# in non-interactive mode. The installer handles:
# - Core + BMM module file installation to _bmad/
# - Agent compilation (YAML → agent files)
# - IDE command generation (.claude/commands/bmad/, .opencode/command/bmad/)
# - Config generation (_bmad/bmm/config.yaml)
# - Manifest tracking

set -e

BMAD_VERSION="6.0.3"
WORKSPACE_DIR="${EXO_WORKSPACE_PATH:-$PWD}"

echo "Installing BMAD Method v${BMAD_VERSION} into ${WORKSPACE_DIR}..."

# Detect which agents/IDEs are configured in this workspace
TOOLS="claude-code"
if [ -d "${WORKSPACE_DIR}/.opencode" ]; then
  TOOLS="claude-code,opencode"
fi

# Run the official BMAD installer in non-interactive mode
npx "bmad-method@${BMAD_VERSION}" install \
  --directory "${WORKSPACE_DIR}" \
  --modules bmm \
  --tools "${TOOLS}" \
  --yes

echo "BMAD Method v${BMAD_VERSION} installed successfully."
