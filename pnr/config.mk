# OpenROAD-flow-scripts settings for the scorer. REPO is set by scripts/layout.sh.
export PLATFORM        = sky130hd
export DESIGN_NAME     = scorer
export VERILOG_FILES   = $(REPO)/rtl/scorer.sv
export SDC_FILE        = $(REPO)/pnr/constraint.sdc
export CORE_UTILIZATION = 40
export PLACE_DENSITY_LB_ADDON = 0.2
