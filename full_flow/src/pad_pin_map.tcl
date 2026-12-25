# =============================================================================
# pad_pin_map.tcl — Exact pad-aligned ODB pin placement for IPAD00 / OTPD01
# DIE_AREA = {300 300 4700 4700} (DBU: 300000..4700000)
# Every pin is placed on metal2, 100% inside DIEAREA, overlapping the exact
# inner OUT1 (IPAD00) or IN1 (OTPD01) metal2 pin of its assigned pad by 4.9 um.
# =============================================================================

set _blk  [ord::get_db_block]
set _tech [ord::get_db_tech]
set _m2   [$_tech findLayer "metal2"]

proc set_exact_pin {pin_name x0 y0 x1 y1} {
    upvar _blk blk
    upvar _m2  m2
    set bterm [$blk findBTerm $pin_name]
    if {$bterm eq "NULL"} {
        error "BTerm not found: $pin_name"
    }
    foreach bp [$bterm getBPins] {
        odb::dbBPin_destroy $bp
    }
    set bpin [odb::dbBPin_create $bterm]
    odb::dbBox_create $bpin $m2 $x0 $y0 $x1 $y1
    $bpin setPlacementStatus FIRM
}

# ---- TOP (y = 4695100..4700000) ----
set_exact_pin "clk"      912950  4695100  915450  4700000
set_exact_pin "rst_n"   1262950  4695100 1265450  4700000
set_exact_pin "cs_n"    1612950  4695100 1615450  4700000
set_exact_pin "we_n"    2312950  4695100 2315450  4700000
set_exact_pin "oe_n"    2662950  4695100 2665450  4700000
set_exact_pin "irq"     2972650  4695100 2975150  4700000
set_exact_pin "osc_en"  3712950  4695100 3715450  4700000
set_exact_pin "osc_out" 4022650  4695100 4025150  4700000

# ---- RIGHT (x = 4695100..4700000) ----
set_exact_pin "addr[0]"     4695100  562950 4700000  565450
set_exact_pin "addr[1]"     4695100  912950 4700000  915450
set_exact_pin "addr[2]"     4695100 1262950 4700000 1265450
set_exact_pin "can_rx"      4695100 1612950 4700000 1615450
set_exact_pin "can_tx"      4695100 2272650 4700000 2275150
set_exact_pin "status_busy" 4695100 2622650 4700000 2625150
set_exact_pin "status_err"  4695100 2972650 4700000 2975150
set_exact_pin "bus_off"     4695100 3672650 4700000 3675150

# ---- BOTTOM (y = 300000..304900) ----
set_exact_pin "din[0]"  562950 300000  565450 304900
set_exact_pin "din[1]"  912950 300000  915450 304900
set_exact_pin "din[2]" 1262950 300000 1265450 304900
set_exact_pin "din[3]" 1612950 300000 1615450 304900
set_exact_pin "din[4]" 2312950 300000 2315450 304900
set_exact_pin "din[5]" 2662950 300000 2665450 304900
set_exact_pin "din[6]" 3012950 300000 3015450 304900
set_exact_pin "din[7]" 3712950 300000 3715450 304900

# ---- LEFT (x = 300000..304900) ----
set_exact_pin "dout[0]" 300000  522650 304900  525150
set_exact_pin "dout[1]" 300000  872650 304900  875150
set_exact_pin "dout[2]" 300000 1222650 304900 1225150
set_exact_pin "dout[3]" 300000 1572650 304900 1575150
set_exact_pin "dout[4]" 300000 2272650 304900 2275150
set_exact_pin "dout[5]" 300000 2622650 304900 2625150
set_exact_pin "dout[6]" 300000 2972650 304900 2975150
set_exact_pin "dout[7]" 300000 3672650 304900 3675150

puts "Placed all 32 signal pins at exact IPAD00/OTPD01 metal2 coordinates."
