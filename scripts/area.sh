#!/usr/bin/env bash
# Synthesise the scorer onto SKY130 standard cells and report cell count and cell area.
set -euo pipefail
cd "$(dirname "$0")/.."
COMMIT=81d3e8f335dfeac866a6e60726a3b3be13dd0e12   # OpenROAD-flow-scripts, pinned
NAME=sky130_fd_sc_hd__tt_025C_1v80.lib            # typical corner: 25 C, 1.8 V
SHA=ec0e1067a35c8bf20b11e58d1e8ac53326067e4dac84a125cc1b917a3518d0d9
LIB=build/$NAME

mkdir -p build
[ -f "$LIB" ] || curl -sSfL -o "$LIB" \
  "https://raw.githubusercontent.com/The-OpenROAD-Project/OpenROAD-flow-scripts/$COMMIT/flow/platforms/sky130hd/lib/$NAME"
echo "$SHA  $LIB" | sha256sum -c --quiet

yosys -q -l build/area.log -p "read_verilog -sv rtl/scorer.sv; synth -top scorer -flatten;
  dfflibmap -liberty $LIB; abc -liberty $LIB; opt_clean; tee -o build/area.rpt stat -liberty $LIB" >/dev/null 2>&1 \
  || { tail -20 build/area.log; exit 1; }
grep -E "Number of cells:|Chip area" build/area.rpt
