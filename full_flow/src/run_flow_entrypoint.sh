#!/usr/bin/env bash
# run_flow_entrypoint.sh — OpenLane PnR launcher for can_controller_collab
# Usage (inside Docker): bash designs/can_controller_collab/full_flow/src/run_flow_entrypoint.sh
# No stdin piping — avoids interactive mode deadlock.
set -euo pipefail
cd /openlane

# Use -file with -interactive: flow.tcl reads the file, runs_file via tclsh.
# DESIGN_DIR must be set before script_openlane.tcl runs.
# We write a wrapper that calls prep first, then sources script_openlane.tcl.
./flow.tcl \
    -design can_controller_collab/full_flow \
    -tag RUN \
    -overwrite \
    -interactive \
    -file designs/can_controller_collab/full_flow/src/openlane_wrapper.tcl
