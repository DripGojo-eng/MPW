yosys read_liberty -lib $::env(PDK_ROOT)/$::env(PDK)/libs.ref/digital_cp8d/lib/cp8d_core_typ.lib
yosys read_verilog -sv -DSYNTHESIS $::env(DESIGN_DIR)/../can_btl.v
yosys read_verilog -sv -DSYNTHESIS $::env(DESIGN_DIR)/../can_crc15.v
yosys read_verilog -sv -DSYNTHESIS $::env(DESIGN_DIR)/../can_bit_stuff.v
yosys read_verilog -sv -DSYNTHESIS $::env(DESIGN_DIR)/../can_error.v
yosys read_verilog -sv -DSYNTHESIS $::env(DESIGN_DIR)/../can_fsm.v
yosys read_verilog -sv -DSYNTHESIS $::env(DESIGN_DIR)/../can_reg_bank.v
yosys read_verilog -sv -DSYNTHESIS $::env(DESIGN_DIR)/../ring_oscillator.v
yosys read_verilog -sv -DSYNTHESIS $::env(DESIGN_DIR)/../can_top.v
yosys hierarchy -top $::env(DESIGN_TOP_CELL_NAME)
yosys proc; yosys opt; yosys fsm; yosys opt; yosys memory; yosys opt
yosys techmap; yosys opt;
yosys dfflibmap -liberty $::env(PDK_ROOT)/$::env(PDK)/libs.ref/digital_cp8d/lib/cp8d_core_typ.lib
yosys abc -liberty $::env(PDK_ROOT)/$::env(PDK)/libs.ref/digital_cp8d/lib/cp8d_core_typ.lib
yosys opt; yosys clean;

# --- Replace XOR300 with two XOR200 cells ---
# XOR300 is 85.8um wide and causes DRT-0085 dead-end pin access on CP8D 2-metal stack.
# XOR300(a,b,c) => XOR200(XOR200(a,b), c) — functionally identical, routeable.
yosys techmap -map $::env(DESIGN_DIR)/src/no_xor300_map.v
yosys opt_clean -purge
# -------------------------------------------

# --- Zero Tie-Cell Handling ---
# SCL CP8D TritonRoute fails on VDDCON/VSSCON pins; do NOT insert tie cells!
yosys setundef -zero
yosys opt_clean
# ------------------------------

yosys write_verilog $::env(DESIGN_DIR)/results/synthesis/$::env(DESIGN_NAME)_sys.v
if {[file exists $::env(DESIGN_DIR)/runs/RUN/results/synthesis]} {
    yosys write_verilog $::env(DESIGN_DIR)/runs/RUN/results/synthesis/$::env(DESIGN_NAME)_sys.v
}
