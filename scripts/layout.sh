#!/usr/bin/env bash
# RTL to GDSII with OpenROAD-flow-scripts. Run inside the openroad/orfs image (Codespace or CI).
set -eo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
ORFS=${ORFS:-/OpenROAD-flow-scripts}
[ -f "$ORFS/env.sh" ] || { echo "OpenROAD not found: run this in the Codespace (see README)"; exit 1; }
source "$ORFS/env.sh"
make -C "$ORFS/flow" DESIGN_CONFIG="$ROOT/pnr/config.mk" REPO="$ROOT" WORK_HOME="$ROOT/build/pnr"
python3 "$ROOT/scripts/layout_summary.py"
