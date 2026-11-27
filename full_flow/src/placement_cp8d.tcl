read_liberty $::env(PDK_ROOT)/$::env(PDK)/libs.ref/digital_cp8d/lib/cp8d_core_typ.lib

read_lef $::env(PDK_ROOT)/$::env(PDK)/libs.tech/openlane/digital_cp8d/lef/tech_cp8d.lef
read_lef $::env(PDK_ROOT)/$::env(PDK)/libs.ref/digital_cp8d/lef/core_cp8d.lef
read_lef $::env(PDK_ROOT)/$::env(PDK)/libs.ref/digital_cp8d/lef/pads_cp8d.lef
read_lef $::env(PDK_ROOT)/$::env(PDK)/libs.ref/digital_cp8d/lef/corner_cp8d.lef


# Read the floorplanned DEF
read_def "$::env(DESIGN_DIR)/runs/RUN/results/floorplan/$::env(DESIGN_NAME)_pdn.def"

# Optimization 1: Clear unneeded tool memory and graphics if enabled
catch {gui::clear_highlights}

# Optimization 2: Explicitly set thread constraints to prevent memory thrashing
set_thread_count 2

# Define tracks and place I/O pins aligned to frame5mmx5mm.gds pads
make_tracks metal1 -x_offset 0 -x_pitch 3.7 -y_offset 0 -y_pitch 3.7
make_tracks metal2 -x_offset 1.95 -x_pitch 3.9 -y_offset 0 -y_pitch 3.9
source "$::env(DESIGN_DIR)/src/pad_pin_map.tcl"

# Reserve 25% metal2 and 15% metal1 capacity so routability-driven placement spreads u_fsm
set_global_routing_layer_adjustment metal1 0.15
set_global_routing_layer_adjustment metal2 0.25

# Set cell horizontal padding (2 sites left/right to give 2-metal-layer routing channels in u_fsm)
set_placement_padding -global -left 2 -right 2

# Run Routability-Driven Global Placement to spread out u_fsm hotspot
global_placement -density $::env(PL_TARGET_DENSITY) -routability_driven -routability_target_rc_metric 1.01 -routability_max_inflation_ratio 2.0 -pad_left 2 -pad_right 2

# Optimization 3: Run detailed placement with one-site gap prevention
detailed_placement -disallow_one_site_gaps

# Verify validity
 check_placement -verbose

# Write outputs
write_def "$::env(DESIGN_DIR)/runs/RUN/results/placement/$::env(DESIGN_NAME)_pl.def"
puts "Success: Manual placement reached."

write_db "$::env(DESIGN_DIR)/runs/RUN/results/placement/$::env(DESIGN_NAME)_plcts.odb"

