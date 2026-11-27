run_yosys_script -indexed_log $::env(RUN_DIR)/logs/synthesis/yosys.log $::env(DESIGN_DIR)/src/yosys_script.tcl
run_openroad_script -indexed_log $::env(RUN_DIR)/logs/floorplan/floorplan.log $::env(DESIGN_DIR)/src/floorplan_cp8d.tcl
run_openroad_script -indexed_log $::env(RUN_DIR)/logs/floorplan/pdn.log $::env(DESIGN_DIR)/src/pdn_cp8d.tcl
run_openroad_script -indexed_log $::env(RUN_DIR)/logs/placement/placement.log $::env(DESIGN_DIR)/src/placement_cp8d.tcl
run_openroad_script -indexed_log $::env(RUN_DIR)/logs/cts/cts.log $::env(DESIGN_DIR)/src/cts_cp8d.tcl
run_openroad_script -indexed_log $::env(RUN_DIR)/logs/routing/routing.log $::env(DESIGN_DIR)/src/routing_cp8d.tcl
run_openroad_script -indexed_log $::env(RUN_DIR)/logs/signoff/rcx.log $::env(DESIGN_DIR)/src/rcx_cp8d.tcl
run_openroad_script -indexed_log $::env(RUN_DIR)/logs/signoff/sta.log $::env(DESIGN_DIR)/src/run_sta.tcl
