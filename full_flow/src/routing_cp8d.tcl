# ----------------------------------------------------------------------------
# OpenROAD Routing Script for SCL 0.8um Process
# ----------------------------------------------------------------------------

# Read design files

read_liberty $::env(PDK_ROOT)/$::env(PDK)/libs.ref/digital_cp8d/lib/cp8d_core_typ.lib

read_lef $::env(PDK_ROOT)/$::env(PDK)/libs.tech/openlane/digital_cp8d/lef/tech_cp8d.lef
read_lef $::env(PDK_ROOT)/$::env(PDK)/libs.ref/digital_cp8d/lef/core_cp8d.lef
read_lef $::env(PDK_ROOT)/$::env(PDK)/libs.ref/digital_cp8d/lef/pads_cp8d.lef
read_lef $::env(PDK_ROOT)/$::env(PDK)/libs.ref/digital_cp8d/lef/corner_cp8d.lef

# Patch dbMaster OBS in memory: poly->via keepout + missing GDS metal2 shapes
if {[file exists "$::env(DESIGN_DIR)/src/master_obs_patch.tcl"]} {
    source "$::env(DESIGN_DIR)/src/master_obs_patch.tcl"
}

# Read the CTS DEF
read_def "$::env(DESIGN_DIR)/runs/RUN/results/cts/$::env(DESIGN_NAME)_plcts.def"

# IMPORTANT NOTE: If the circuit is combinational, the placement DEF can be used 
# for routing, and the 'cts_cp8d.tcl' script can be skipped.
# 
# To skip the CTS step:
# 1. Comment out the 'read_def ... cts ...' line above.
# 2. Uncomment the 'read_def ... placement ...' line below.
# 3. Skip the step: run_openroad_script $::env(DESIGN_DIR)/src/cts_cp8d.tcl
#
# read_def "$::env(DESIGN_DIR)/runs/RUN/results/placement/$::env(DESIGN_NAME)_pl.def"


make_tracks metal1 -x_offset 0 -x_pitch 3.7 -y_offset 0 -y_pitch 3.7
make_tracks metal2 -x_offset 1.95 -x_pitch 3.9 -y_offset 0 -y_pitch 3.9

# Pin Placement (exact pad-aligned locations)
source "$::env(DESIGN_DIR)/src/pad_pin_map.tcl"

# Use multi-threading for fast routing convergence
set_thread_count 8

# Routing layer settings (mild capacity reservation for vias & pin access)
set_global_routing_layer_adjustment metal1 0.05
set_global_routing_layer_adjustment metal2 0.10

# Restricted layers
set_routing_layers -signal metal1-metal2 -clock metal1-metal2

# Add targeted via/metal2 blockages from KLayout DRC (only if needed after master_obs_patch)
if {[file exists "$::env(DESIGN_DIR)/src/klayout_drc_blockages.tcl"]} {
    source "$::env(DESIGN_DIR)/src/klayout_drc_blockages.tcl"
}

# Global routing
global_route -verbose -congestion_iterations 100 -allow_congestion

# Clean up empty floating nets before detailed routing
set db_block_nets [[ord::get_db_block] getNets]
foreach net $db_block_nets {
    if {[$net getITermCount] == 0 && [$net getBTermCount] == 0} {
        puts "Cleaned up empty floating net: [$net getName]"
        odb::dbNet_destroy $net
    }
}

# Detailed routing (run to full convergence for 0 DRC)
detailed_route \
    -output_drc "$::env(DESIGN_DIR)/runs/RUN/results/routing/drc.rpt" \
    -verbose 1

# Post-route: Insert filler cells into empty sites for Nwell/substrate continuity
set ::env(FP_FILL_CELL) "FILLER1 FILLER2 FILLER3 FILLER4 FILLER5 FILLER6"
filler_placement -prefix FILLER [list "FILLER1" "FILLER2" "FILLER3" "FILLER4" "FILLER5" "FILLER6"]

# Write outputs
 write_def "$::env(DESIGN_DIR)/runs/RUN/results/routing/$::env(DESIGN_NAME)_rt.def"
#write_def "$::env(DESIGN_DIR)/5_klayout/$::env(DESIGN_NAME)_rt.def"

 write_verilog -include_pwr_gnd "$::env(DESIGN_DIR)/runs/RUN/results/routing/$::env(DESIGN_NAME)_rt_pwr.v"
#write_verilog -include_pwr_gnd "$::env(DESIGN_DIR)/5_klayout/$::env(DESIGN_NAME)_rt_pwr.v"

write_verilog -remove_cells {FILLER1 FILLER2 FILLER3 FILLER4 FILLER5 FILLER6 CORNER} "$::env(DESIGN_DIR)/runs/RUN/results/routing/$::env(DESIGN_NAME)_rt_sim.v"

