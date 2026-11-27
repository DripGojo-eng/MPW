# =============================================================================
# pad_pin_map.tcl — Exact pad-aligned ODB pin placement for frame5mmx5mm.gds
# DIE_AREA = {300 300 4700 4700} (DBU: 300000..4700000)
# Every pin is placed on metal2, 100% inside DIEAREA, overlapping the exact
# inner PADIN metal2 pin of its assigned SPAD00 / ASPAD00 pad by 4.9 um.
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
    # Remove any existing BPins
    foreach bp [$bterm getBPins] {
        odb::dbBPin_destroy $bp
    }
    set bpin [odb::dbBPin_create $bterm]
    odb::dbBox_create $bpin $m2 $x0 $y0 $x1 $y1
    $bpin setPlacementStatus FIRM
}

# ---- TOP (y = 4695100..4700000) ----
set_exact_pin "clk"      869350  4695100  871850  4700000
set_exact_pin "rst_n"   1117500  4695100 1122500  4700000
set_exact_pin "cs_n"    1569350  4695100 1571850  4700000
set_exact_pin "we_n"    2167500  4695100 2172500  4700000
set_exact_pin "oe_n"    2619350  4695100 2621850  4700000
set_exact_pin "irq"     2867500  4695100 2872500  4700000
set_exact_pin "osc_en"  3669350  4695100 3671850  4700000
set_exact_pin "osc_out" 3917500  4695100 3922500  4700000

# ---- RIGHT (x = 4695100..4700000) ----
set_exact_pin "addr[0]"     4695100  519350 4700000  521850
set_exact_pin "addr[1]"     4695100  767500 4700000  772500
set_exact_pin "addr[2]"     4695100 1219350 4700000 1221850
set_exact_pin "can_rx"      4695100 1467500 4700000 1472500
set_exact_pin "can_tx"      4695100 2269350 4700000 2271850
set_exact_pin "status_busy" 4695100 2517500 4700000 2522500
set_exact_pin "status_err"  4695100 2969350 4700000 2971850
set_exact_pin "bus_off"     4695100 3567500 4700000 3572500

# ---- BOTTOM (y = 300000..304900) ----
set_exact_pin "din[0]"  417500 300000  422500 304900
set_exact_pin "din[1]"  869350 300000  871850 304900
set_exact_pin "din[2]" 1117500 300000 1122500 304900
set_exact_pin "din[3]" 1569350 300000 1571850 304900
set_exact_pin "din[4]" 2167500 300000 2172500 304900
set_exact_pin "din[5]" 2619350 300000 2621850 304900
set_exact_pin "din[6]" 2867500 300000 2872500 304900
set_exact_pin "din[7]" 3669350 300000 3671850 304900

# ---- LEFT (x = 300000..304900) ----
set_exact_pin "dout[0]" 300000  519350 304900  521850
set_exact_pin "dout[1]" 300000  767500 304900  772500
set_exact_pin "dout[2]" 300000 1219350 304900 1221850
set_exact_pin "dout[3]" 300000 1467500 304900 1472500
set_exact_pin "dout[4]" 300000 2269350 304900 2271850
set_exact_pin "dout[5]" 300000 2517500 304900 2522500
set_exact_pin "dout[6]" 300000 2969350 304900 2971850
set_exact_pin "dout[7]" 300000 3567500 304900 3572500

puts "Placed all 32 signal pins at exact frame5mmx5mm PADIN metal2 coordinates."
