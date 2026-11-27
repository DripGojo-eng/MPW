# openlane_wrapper.tcl — called by flow.tcl -interactive -file
# Runs prep to initialize DESIGN_DIR and all OpenLane env vars,
# then sources script_openlane.tcl which calls the individual step scripts.
package require openlane

prep -design can_controller_collab/full_flow -tag RUN -overwrite

source $::env(DESIGN_DIR)/src/script_openlane.tcl
