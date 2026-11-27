
# ----------------------------------------------------------------------------
# OpenROAD Routing Script for SCL 0.8um for CTS
# ----------------------------------------------------------------------------

read_liberty $::env(PDK_ROOT)/$::env(PDK)/libs.ref/digital_cp8d/lib/cp8d_core_typ.lib

read_lef $::env(PDK_ROOT)/$::env(PDK)/libs.tech/openlane/digital_cp8d/lef/tech_cp8d.lef
read_lef $::env(PDK_ROOT)/$::env(PDK)/libs.ref/digital_cp8d/lef/core_cp8d.lef
read_lef $::env(PDK_ROOT)/$::env(PDK)/libs.ref/digital_cp8d/lef/pads_cp8d.lef
read_lef $::env(PDK_ROOT)/$::env(PDK)/libs.ref/digital_cp8d/lef/corner_cp8d.lef

read_db "$::env(DESIGN_DIR)/runs/RUN/results/placement/$::env(DESIGN_NAME)_plcts.odb"

# Define the clock constraints manually since characterization failed
set_cmd_units -time ns -capacitance pF -resistance kOhm -voltage V -current mA

# Create the clock tree
create_clock -name CLK -period $::env(CLOCK_PERIOD) [get_ports clk]
set_propagated_clock [all_clocks]

# We use the buffers you identified in your SCL800 library
clock_tree_synthesis -root_buf INVR00 -buf_list "INVR01 INVR02 INVR03 INVR04" -sink_clustering_enable


# Legalize the newly inserted buffers
#hold_slack_margin 0.1
#setup_slack_margin 0.0

repair_clock_nets

# Re-apply cell horizontal padding (session-level setting, not persisted in .odb)
set_placement_padding -global -left 1 -right 1

detailed_placement -disallow_one_site_gaps
check_placement -verbose

# NOTE: filler_placement moved to post-routing (in routing_cp8d.tcl)
# to keep routing channels and via access 100% free of filler obstructions.

# Save the result
write_db  "$::env(DESIGN_DIR)/runs/RUN/results/cts/$::env(DESIGN_NAME)_plcts.odb"
write_def "$::env(DESIGN_DIR)/runs/RUN/results/cts/$::env(DESIGN_NAME)_plcts.def"
