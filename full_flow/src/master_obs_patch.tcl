# Auto-generated master OBS patch (poly->via keepout + missing GDS metal2)
set _db [ord::get_db]
set _tech [$_db getTech]
set _via_l [$_tech findLayer "via"]
set _m2_l  [$_tech findLayer "metal2"]
set _via_obs_cnt 0
set _m2_obs_cnt 0
set _m [$_db findMaster "ADNR00"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 2700 2050 21500 8350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2800 8350 21300 9950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2700 9950 21500 23200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2700 23200 12300 26200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_m2_l 20450 7900 20850 10400
  incr _m2_obs_cnt
  odb::dbBox_create $_m $_m2_l 4850 11800 5250 14300
  incr _m2_obs_cnt
  odb::dbBox_create $_m $_m2_l 12650 12050 13050 14550
  incr _m2_obs_cnt
}
set _m [$_db findMaster "ADR100"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 92600 3200 101500 6100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 92600 6100 96900 7950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 30700 -1400 84100 750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 30700 750 84200 1950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 8050 1950 21550 2050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 30700 1950 84200 2050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 8050 2050 21550 2550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 30700 2050 91100 2550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 8050 2550 21550 2750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 23300 2550 28500 2750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 30700 2550 91100 2750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4450 2750 21550 3550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 23300 2750 28500 3550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 30700 2750 91100 3550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4450 3550 21550 5150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 23300 3550 28500 5150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 30700 3550 92500 5150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4450 5150 21500 6500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 23300 5150 28500 6500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 30700 5150 92500 6500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4450 6500 21500 6750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 23300 6500 28500 6750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 30700 6500 84200 6750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 88200 6500 92500 6750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4450 6750 21550 7250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 23300 6750 28500 7250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 30700 6750 84200 7250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 88200 6750 92500 7250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4450 7250 28500 7850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 30700 7250 84200 7850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 88200 7250 92500 7850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4450 7850 28500 12100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 30700 7850 84200 12100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4450 12100 84200 17400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4450 17400 84200 17500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 92100 17400 96400 17500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4450 17500 84200 17600
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 88200 17500 89500 17600
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 91100 17500 96400 17600
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4450 17600 84200 19650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 88200 17600 96400 19650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4450 19650 96400 20600
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4450 20600 102000 21700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4450 21700 92500 21800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 93500 21700 102000 21800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4450 21800 91100 23400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 93500 21800 102000 23400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 11400 23400 91100 23500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 93500 23400 102000 23500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 11400 23500 91100 23700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 11400 23700 84100 25200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 30700 25200 84100 27700
  incr _via_obs_cnt
}
set _m [$_db findMaster "AND200"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 3200 2350 12300 2950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 3200 2950 19850 23200
  incr _via_obs_cnt
}
set _m [$_db findMaster "AND201"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 3200 1550 12300 2950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 3200 2950 19850 24000
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 11200 24000 19850 24300
  incr _via_obs_cnt
}
set _m [$_db findMaster "AND300"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 2650 2050 13750 8550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2650 8550 13250 10150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2650 10150 13750 11950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 11950 13750 13550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2650 13550 13750 22450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 14700 2500 24050 8550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 14850 8550 24050 10150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 14700 10150 24050 22450
  incr _via_obs_cnt
}
set _m [$_db findMaster "AND400"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l -350 1150 22550 2050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -350 2050 29700 10350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -350 10350 28450 11950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -350 11950 29700 22300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -350 22300 22550 22900
  incr _via_obs_cnt
}
set _m [$_db findMaster "AND500"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 25400 3250 35050 10200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 26150 10200 35050 11800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 25400 11800 35050 23100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2600 -50 15500 10250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 10250 15500 11850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2600 11850 15500 24100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 15700 -50 24650 10200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 15700 10200 24550 11800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 15700 11800 24650 24100
  incr _via_obs_cnt
}
set _m [$_db findMaster "AOI400"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 2650 2050 10950 12000
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 12000 10950 13600
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2650 13600 10950 23500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 11550 2050 19450 8300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 11550 8300 20950 9800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 11550 9800 20850 11400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 11550 11400 20950 23500
  incr _via_obs_cnt
}
set _m [$_db findMaster "BUFF00"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 2850 2350 10150 23400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5550 23400 10150 23600
  incr _via_obs_cnt
}
set _m [$_db findMaster "CDRI00"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 500 2050 5700 23000
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 8600 2050 13800 23000
  incr _via_obs_cnt
}
set _m [$_db findMaster "CDRI01"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 8400 750 14050 12550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10800 12550 13700 26450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 400 200 5600 27900
  incr _via_obs_cnt
}
set _m [$_db findMaster "DC2400"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 6650 10600 9500 10700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5200 10700 9500 16300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5200 16300 8950 17900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5200 17900 9500 23400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 22650 -3450 68800 1950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10450 1950 81350 5150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10550 5150 81350 6750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10450 6750 81350 16300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10550 16300 81350 17900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10450 17900 81350 23400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 26950 23400 43050 24200
  incr _via_obs_cnt
}
set _m [$_db findMaster "DELY00"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 2800 2500 10800 8700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4100 8700 9000 14950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4100 14950 10800 22050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 16400 2500 24400 8700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 17600 8700 22500 14950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 17600 14950 24400 17100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 17700 17100 24400 22050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 30000 2500 38000 8700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 31200 8700 36100 14950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 31200 14950 38000 17100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 31300 17100 38000 22050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 43600 2500 51600 8700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 44800 8700 49700 14950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 44800 14950 51600 17100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 44900 17100 51600 22050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 57200 2500 65200 8700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 58400 8700 63300 14950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 58400 14950 65200 17100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 58500 17100 65200 22050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 70800 2500 73700 9500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 68650 9500 73700 13800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 70800 13800 73700 22050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 79300 2500 82200 9500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 77200 9500 82200 13800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 79300 13800 82200 22050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 87800 2500 90700 9500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 85700 9500 90700 13800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 87800 13800 90700 22250
  incr _via_obs_cnt
}
set _m [$_db findMaster "DFCL11"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 75700 2750 78800 7050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 80100 2750 83000 7050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 75700 7050 83000 7650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 75800 7650 83000 9250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 75700 9250 83200 10450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 74900 10450 83200 11350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 74900 11350 79200 11750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 79900 11350 83200 11750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 74900 11750 79200 13350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 79900 11750 82900 13350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 74900 13350 79200 14750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 79900 13350 83200 14750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 76100 14750 79200 23950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 79900 14750 83200 23950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 79900 23950 83200 24150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6900 2050 47500 2750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6900 2750 47500 3050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 54600 2750 58900 3050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 61400 2750 64500 3050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 64700 2750 70100 3050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 3050 51900 7450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 54600 3050 58900 7450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 61400 3050 64500 7450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 64700 3050 70100 7450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 7450 51900 7850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 54600 7450 58900 7850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 61400 7450 70100 7850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 7850 51900 8050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 54600 7850 58900 8050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 61400 7850 71100 8050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 8050 51800 9650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 54600 8050 58900 9650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 61400 8050 71100 9650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 9650 51900 10150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 54600 9650 58900 10150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 61400 9650 71100 10150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 10150 58900 10950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 61400 10150 71100 10950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 10950 58900 11750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 61400 10950 65800 11750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 68000 10950 71100 11750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 11750 58900 14450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 61400 11750 64500 14450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 68000 11750 71100 14450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 14450 52100 15400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 54600 14450 58900 15400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 61400 14450 64500 15400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 68000 14450 71100 15400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 15400 52100 16200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 53300 15400 64500 16200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 68000 15400 71100 16200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 16200 47400 17800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 49000 16200 51800 17800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 53400 16200 64500 17800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 68000 16200 71100 17800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 17800 47500 18500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 49000 17800 52100 18500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 53300 17800 64500 18500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 68000 17800 71100 18500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 18500 47500 22250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 49000 18500 52100 22250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 53300 18500 60200 22250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 68000 18500 71100 22250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6900 22250 47500 22800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 49000 22250 52100 22800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 53300 22250 60200 22800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 68000 22250 71100 22800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6900 22800 47500 23300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 49000 22800 52100 23300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 53300 22800 60200 23300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6900 23300 47500 26350
  incr _via_obs_cnt
}
set _m [$_db findMaster "DFFL11"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 53500 2250 58900 10950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 55800 10950 58700 22800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6900 2050 41700 2250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6900 2250 41700 3050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 48800 2250 53100 3050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 3050 46100 8050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 48800 3050 53100 8050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 8050 46000 9650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 48800 8050 53100 9650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 9650 46100 10150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 48800 9650 53100 10150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 10150 53100 14450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 14450 46300 15400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 48800 14450 53100 15400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 15400 46300 15700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 47500 15400 53100 15700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 15700 46300 16200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 47500 15700 51900 16200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 16200 41600 17800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 43200 16200 46000 17800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 47600 16200 51900 17800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 17800 41700 22250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 43200 17800 46300 22250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 47500 17800 51900 22250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6900 22250 41700 23300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 43200 22250 46300 23300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 47500 22250 51900 23300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6900 23300 41700 25100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 47500 23300 51900 25100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6900 25100 41700 26350
  incr _via_obs_cnt
}
set _m [$_db findMaster "DFPC11"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 84600 2650 87700 7050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 89000 2650 91900 7050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 84600 7050 91900 7650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 84700 7650 91900 9250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 84600 9250 92100 10450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 83800 10450 92100 11350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 83800 11350 88100 11750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 88800 11350 92100 11750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 83800 11750 88100 13350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 88800 11750 91800 13350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 83800 13350 88100 14750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 88800 13350 92100 14750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 85000 14750 88100 24050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 88800 14750 92100 24050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6900 2050 53000 2750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6900 2750 53000 3050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 60100 2750 64400 3050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 66900 2750 70000 3050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 71300 2750 79000 3050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 3050 57400 7450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 60100 3050 64400 7450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 66900 3050 70000 7450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 71300 3050 79000 7450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 7450 57400 7850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 60100 7450 64400 7850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 66900 7450 79000 7850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 7850 57400 8050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 60100 7850 64400 8050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 66900 7850 80000 8050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 8050 57300 9650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 60100 8050 64400 9650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 66900 8050 80000 9650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 9650 57400 10150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 60100 9650 64400 10150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 66900 9650 80000 10150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 10150 64400 10950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 66900 10150 80000 10950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 10950 64400 11650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 66900 10950 76000 11650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 76900 10950 80000 11650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 11650 64400 11750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 66900 11650 74550 11750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 76900 11650 80000 11750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 11750 64400 13250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 66900 11750 70000 13250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 71400 11750 74550 13250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 76900 11750 80000 13250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 13250 64400 14450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 66900 13250 70000 14450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 71400 13250 76000 14450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 76900 13250 80000 14450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 14450 57600 15400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 60100 14450 64400 15400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 66900 14450 70000 15400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 71400 14450 76000 15400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 76900 14450 80000 15400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 15400 57600 16200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 58800 15400 70000 16200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 71400 15400 76000 16200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 76900 15400 80000 16200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 16200 52900 17800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 54500 16200 57300 17800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 58900 16200 70000 17800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 71400 16200 76000 17800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 76900 16200 80000 17800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 17800 53000 18500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 54500 17800 57600 18500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 58800 17800 70000 18500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 71400 17800 76000 18500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 76900 17800 80000 18500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 18500 53000 22250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 54500 18500 57600 22250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 58800 18500 65700 22250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 71400 18500 76000 22250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 76900 18500 80000 22250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6900 22250 53000 22900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 54500 22250 57600 22900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 58800 22250 65700 22900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 71400 22250 76000 22900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 76900 22250 80000 22900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6900 22900 53000 23300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 54500 22900 57600 23300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 58800 22900 65700 23300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6900 23300 53000 23400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 58800 23300 65700 23400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6900 23400 53000 26350
  incr _via_obs_cnt
}
set _m [$_db findMaster "DFPR11"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 61100 2750 68800 7450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 60000 7450 68800 7850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 60000 7850 69800 10950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 60000 10950 65800 11650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 66700 10950 69800 11650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 60000 11650 64350 11750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 66700 11650 69800 11750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 61200 11750 64350 13250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 66700 11750 69800 13250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 61200 13250 65800 22900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 66700 13250 69800 22900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 74400 2750 77500 7050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 78800 2750 81700 7050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 74400 7050 81700 7650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 74500 7650 81700 9250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 74400 9250 81900 10450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 73600 10450 81900 11350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 73600 11350 77900 11750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 78600 11350 81900 11750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 73600 11750 77900 13350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 78600 11750 81600 13350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 73600 13350 77900 14750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 78600 13350 81900 14750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 74800 14750 77900 23950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 78600 14750 81900 23950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 78600 23950 81900 24050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6900 2050 48200 3050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 3050 52600 8050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 55300 3050 59600 8050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 8050 52500 9650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 55300 8050 59600 9650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 9650 52600 10150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 55300 9650 59600 10150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 10150 59600 14450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 14450 52800 15400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 55300 14450 59600 15400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 15400 52800 15700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 54000 15400 59600 15700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 15700 52800 16200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 54000 15700 58400 16200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 16200 48100 17800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 49700 16200 52500 17800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 54100 16200 58400 17800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1400 17800 48200 22550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 49700 17800 52800 22550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 54000 17800 58400 22550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6900 22550 48200 23300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 49700 22550 52800 23300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 54000 22550 58400 23300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6900 23300 48200 26350
  incr _via_obs_cnt
}
set _m [$_db findMaster "INVR00"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 2650 2500 6950 8500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 8500 6950 10100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2650 10100 6950 22050
  incr _via_obs_cnt
}
set _m [$_db findMaster "INVR01"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 2650 2150 6950 9050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 9050 6950 10650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2650 10650 6950 22050
  incr _via_obs_cnt
}
set _m [$_db findMaster "INVR02"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 2650 2050 7850 8350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 8350 7850 9950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2650 9950 7850 23000
  incr _via_obs_cnt
}
set _m [$_db findMaster "INVR03"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 3800 1450 10700 23000
  incr _via_obs_cnt
}
set _m [$_db findMaster "INVR04"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 3650 1050 10550 23600
  incr _via_obs_cnt
}
set _m [$_db findMaster "INVR05"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 3500 1750 10800 24700
  incr _via_obs_cnt
}
set _m [$_db findMaster "LTCH11"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 5100 50 22300 2350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5100 2350 31000 2550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5100 2550 35400 3250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2200 3250 35400 22650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5100 22650 35400 22900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5100 22900 31000 23100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5100 23100 22300 27100
  incr _via_obs_cnt
}
set _m [$_db findMaster "LTCL11"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 41650 1450 54950 2550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41650 2550 54950 5950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 56450 2550 59350 5950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 40250 5950 54950 6550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 56450 5950 59350 6550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 40250 6550 54950 9450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 55550 6550 59350 9450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 40250 9450 54950 9600
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 55550 9450 58850 9600
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 40250 9600 54950 10250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 55550 9600 58550 10250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41650 10250 54950 11200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 55550 10250 58550 11200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41650 11200 54950 11800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 55550 11200 58850 11800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41650 11800 59350 14950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41750 14950 59350 16550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41650 16550 59350 22700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41650 22700 54950 23300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 34100 2050 38750 23400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5100 50 22300 2050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5100 2050 31100 3250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2200 3250 31100 22650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5100 22650 31100 23400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5100 23400 22300 27100
  incr _via_obs_cnt
}
set _m [$_db findMaster "LTPC11"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 50850 2550 59950 6550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 61450 2550 64350 6550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 50850 6550 59950 9450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 60550 6550 64350 9450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 50850 9450 59950 9600
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 60550 9450 63850 9600
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 50850 9600 59950 11200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 60550 9600 63550 11200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 50850 11200 59950 11800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 60550 11200 63850 11800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 50850 11800 64350 23100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 34100 450 38750 23400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41650 450 46850 4350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 40250 4350 46850 8400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 40250 8400 48550 8650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41650 8650 48550 16100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41750 16100 48550 17700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41650 17700 48550 23400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5100 50 22300 450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5100 450 31100 3250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2200 3250 31100 22650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5100 22650 31100 23400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5100 23400 22300 27100
  incr _via_obs_cnt
}
set _m [$_db findMaster "LTPR11"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 45750 2550 54950 11800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 55250 2550 59250 11800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 45750 11800 59350 16100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 45750 16100 54950 22900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 56450 16100 59350 22900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 36350 2050 43450 5950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 35150 5950 43450 10250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 36350 10250 43450 23400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5100 50 22300 2450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5100 2450 32850 3250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2200 3250 32850 22650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5100 22650 32850 23300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5100 23300 22300 27100
  incr _via_obs_cnt
}
set _m [$_db findMaster "MX2100"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 18850 2050 27150 7450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 19250 7450 27150 9050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 18850 9050 27150 16300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 19250 16300 27150 17900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 18850 17900 27150 23100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -100 1100 17700 7450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -100 7450 17650 9050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -100 9050 17700 16300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -100 16300 17650 17900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -100 17900 17700 24250
  incr _via_obs_cnt
}
set _m [$_db findMaster "MX4100"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 63400 2350 72100 5150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 65000 5150 72000 6750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 63400 6750 72100 7850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 15650 17500 24600 18600
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 15650 18600 24500 20200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 15650 20200 24600 23100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 29900 17500 38850 18600
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 30000 18600 38850 20200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 29900 20200 38850 23100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 63150 17500 72100 18600
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 63150 18600 72000 20200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 63150 20200 72100 23100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 29900 -2100 60900 5150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 30000 5150 60900 6750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 29900 6750 60900 9050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 50950 9050 60850 10250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 48750 10250 60850 14550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 50950 14550 60850 17500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 42400 17500 60850 18600
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 42500 18600 60850 20200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 42400 20200 60850 23100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 50950 23100 60850 23400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 77400 1150 100300 3050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 77400 3050 106600 7450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 77500 7450 106600 9050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 77450 9050 106600 16300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 77500 16300 106600 17900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 77450 17900 106600 22300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 77450 22300 99200 23450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 81750 23450 99200 23700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -350 250 8700 2350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -350 2350 8700 2850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 15900 2350 23400 2850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -350 2850 15450 2950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 15900 2850 23400 2950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -350 2950 23400 3550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -350 3550 24600 5150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -350 5150 24500 5250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -350 5250 18350 6750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 20300 5250 24500 6750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -350 6750 18350 7750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 20300 6750 24600 7750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -350 7750 1150 7850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 7750 18350 7850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 20300 7750 24600 7850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6100 7850 18350 14450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6100 14450 15450 17500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -100 17500 1150 17600
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 17500 15450 17600
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -100 17600 15450 23400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -100 23400 8750 25200
  incr _via_obs_cnt
}
set _m [$_db findMaster "NND200"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 3200 2350 8700 9050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 3200 9050 8950 9150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10550 9050 12300 9150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 3200 9150 12300 14550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 3200 14550 8300 23200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 9400 14550 12300 23200
  incr _via_obs_cnt
}
set _m [$_db findMaster "NND201"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 3200 1550 8700 9050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 3200 9050 8950 9150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10550 9050 12300 9150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 3200 9150 12300 11050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 3150 11050 12300 14550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 3150 14550 8300 23200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 9400 14550 12300 23200
  incr _via_obs_cnt
}
set _m [$_db findMaster "NND300"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 2650 2050 14300 8550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2650 8550 13250 10150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2650 10150 14300 11950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 11950 14300 13550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2650 13550 14300 15050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 3350 15050 6250 22450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 7400 15050 10300 22450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 11400 15050 14300 22450
  incr _via_obs_cnt
}
set _m [$_db findMaster "NND400"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l -350 1250 22550 22900
  incr _via_obs_cnt
}
set _m [$_db findMaster "NND500"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 2950 -50 5850 5150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6150 -50 9050 5150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10050 -50 12950 5150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2950 5150 5850 6750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6150 5150 9050 6750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10050 5150 12850 6750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2950 6750 5850 7100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6150 6750 9050 7100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10050 6750 12950 7100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2950 7100 5850 8600
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6150 7100 9050 8600
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10050 7100 15500 8600
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2950 8600 9050 10100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10050 8600 15500 10100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2950 10100 8950 11700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10550 10100 15500 11700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2950 11700 15500 11950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2600 11950 15500 14600
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2600 14600 7500 16100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 8600 14600 15500 16100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2600 16100 7500 16250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 8600 16100 11500 16250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 12600 16100 15500 16250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4600 16250 7500 24100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 8600 16250 11500 24100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 12600 16250 15500 24100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 15700 -50 23250 9000
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 15700 9000 24650 10200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 15700 10200 24550 11800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 15700 11800 24650 13300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 15700 13300 21150 24100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 21200 13300 24100 24100
  incr _via_obs_cnt
}
set _m [$_db findMaster "NND600"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 27000 1950 45000 2050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -50 2050 45000 21250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -50 21250 40600 23400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 27000 23400 40600 23450
  incr _via_obs_cnt
}
set _m [$_db findMaster "NND700"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l -50 2050 14450 23400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 31500 1950 49500 2050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 14650 2050 49500 21250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 14650 21250 45100 23400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 31500 23400 45100 23450
  incr _via_obs_cnt
}
set _m [$_db findMaster "NOR200"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 2050 1950 10850 13600
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 13600 10850 15200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2050 15200 10850 23450
  incr _via_obs_cnt
}
set _m [$_db findMaster "NOR201"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 2050 1750 10850 13600
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 13600 10850 15200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2050 15200 10850 26650
  incr _via_obs_cnt
}
set _m [$_db findMaster "NOR300"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l -50 1050 19200 26050
  incr _via_obs_cnt
}
set _m [$_db findMaster "NOR400"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 2650 850 7300 12850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 12850 7300 14450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2650 14450 7300 16550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4400 16550 7300 18950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4400 18950 8450 21850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5550 21850 8450 22300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4400 22300 8450 25200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4400 25200 7300 30350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 8950 850 27000 7150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10550 7150 27000 8750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 8950 8750 27000 16550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 9950 16550 12850 18950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 15900 16550 18800 18950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 20600 16550 23500 18950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 9950 18950 14000 21850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 15900 18950 19950 21850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 20600 18950 24650 21850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 11100 21850 14000 22300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 17050 21850 19950 22300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 21750 21850 24650 22300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 9950 22300 14000 25200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 15900 22300 19950 25200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 20600 22300 24650 25200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 9950 25200 12850 30350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 15900 25200 18800 30350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 20600 25200 23500 30350
  incr _via_obs_cnt
}
set _m [$_db findMaster "NOR500"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 150 750 17250 25250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 21050 800 23950 1400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 25450 800 28350 1400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 21050 1400 23950 2950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 25450 1400 28350 2950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 28650 1400 38400 2950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 21050 2950 23950 5850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 25450 2950 28350 5850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 28650 2950 38400 5850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 40300 2950 47350 5850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 21050 5850 23950 7850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 25450 5850 28350 7850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 28650 5850 38400 7850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 40300 5850 43250 7850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 21050 7850 23950 10500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 25450 7850 28350 10500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 28650 7850 44150 10500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 19150 10500 23950 11700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 25450 10500 28350 11700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 28650 10500 44150 11700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 19150 11700 25250 12150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 25450 11700 28350 12150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 28650 11700 44150 12150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 19150 12150 25250 12350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 25450 12150 28350 12350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 28650 12150 38400 12350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41050 12150 44150 12350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 19150 12350 25250 12700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 25450 12350 28350 12700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 28650 12350 40050 12700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41050 12350 44150 12700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 19150 12700 25250 13950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 25450 12700 28350 13950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 30050 12700 40050 13950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41050 12700 44150 13950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 19150 13950 25250 14200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 25450 13950 28350 14200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 30050 13950 40050 14200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41050 13950 44050 14200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 19150 14200 28450 14300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 30050 14200 40050 14300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41050 14200 44050 14300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 19150 14300 40050 14700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41050 14300 44050 14700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 19150 14700 20650 14800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 22250 14700 40050 14800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41050 14700 44050 14800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 22250 14800 40050 15550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41050 14800 44050 15550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 22250 15550 40050 16300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41050 15550 44150 16300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 21850 16300 40050 17350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41050 16300 44150 17350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 22150 17350 30350 23000
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 33150 17350 40050 23000
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41050 17350 44150 23000
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 22150 23000 30350 23100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 33150 23000 40050 23100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 22150 23100 30350 25300
  incr _via_obs_cnt
}
set _m [$_db findMaster "NOR600"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l -50 200 17700 25200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41689 200 59444 25200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 29600 2100 38250 2500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 23850 2500 28850 9000
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 29600 2500 38250 9000
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 23850 9000 38250 10900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 21600 10900 38250 13450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 21600 13450 41350 17750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 21600 17750 40650 24050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 25950 24050 40650 24450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 27800 24450 40650 25300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_m2_l 44494 8050 44495 10550
  incr _m2_obs_cnt
  odb::dbBox_create $_m $_m2_l 48394 8750 48395 11250
  incr _m2_obs_cnt
}
set _m [$_db findMaster "NOR700"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l -50 1050 19200 26050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 43300 850 61350 2350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 23000 2350 32100 2950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 43300 2350 61350 2950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 23000 2950 39650 7150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 43300 2950 61350 7150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 23000 7150 39650 8100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 43300 7150 59750 8100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 23000 8100 59750 8750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 23000 8750 61350 12700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 23000 12700 41650 16550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 43300 12700 61350 16550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 23000 16550 41650 18950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 46800 16550 49700 18950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 51500 16550 54400 18950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 57450 16550 60350 18950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 23000 18950 41650 21850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 45650 18950 49700 21850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 50350 18950 54400 21850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 56300 18950 60350 21850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 23000 21850 41650 22300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 45650 21850 48550 22300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 50350 21850 53250 22300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 56300 21850 59200 22300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 23000 22300 41650 23200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 45650 22300 49700 23200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 50350 22300 54400 23200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 56300 22300 60350 23200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 25600 23200 41650 25200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 45650 23200 49700 25200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 50350 23200 54400 25200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 56300 23200 60350 25200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 25600 25200 41650 26750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 46800 25200 49700 26750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 51500 25200 54400 26750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 57450 25200 60350 26750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 46800 26750 49700 30350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 51500 26750 54400 30350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 57450 26750 60350 30350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 63000 850 67650 12850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 63000 12850 67550 14450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 63000 14450 67650 16550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 63000 16550 65900 18950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 61850 18950 65900 21850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 61850 21850 64750 22300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 61850 22300 65900 25200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 63000 25200 65900 30350
  incr _via_obs_cnt
}
set _m [$_db findMaster "OAI400"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 6350 1850 13750 9650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6350 9650 15350 11250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6650 11250 15350 12850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6350 12850 15350 23800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 16350 1850 19250 9450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 20350 1850 23250 9450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 16350 9450 23250 9750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 16350 9750 24650 10950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 16350 10950 24550 12550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 16350 12550 24650 23800
  incr _via_obs_cnt
}
set _m [$_db findMaster "OR2100"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 1800 1050 14500 9100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1800 9100 16750 9150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1800 9150 16850 11350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1800 11350 10850 12000
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 11600 11350 16850 12000
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1800 12000 10850 15750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 13950 12000 16850 15750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 15750 10850 17350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 13950 15750 16850 17350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1800 17350 10850 22150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 13950 17350 16850 22150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1800 22150 10850 23950
  incr _via_obs_cnt
}
set _m [$_db findMaster "OR2101"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 11600 1050 14500 8050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 11600 8050 16150 10550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 11600 10550 16750 10950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 11850 10950 16750 11150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 11850 11150 16850 12650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 12500 12650 16850 13450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 13950 13450 16850 23250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1800 1050 10850 15050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 15050 10850 16650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 1800 16650 10850 24550
  incr _via_obs_cnt
}
set _m [$_db findMaster "OR3100"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 150 1050 17250 2450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 2450 23750 5350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 5350 20450 13450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 13450 21500 15850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 15850 12550 16350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 16150 15850 21500 16350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 16350 12550 22750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 18600 16350 21500 22750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 22750 12550 26050
  incr _via_obs_cnt
}
set _m [$_db findMaster "OR4100"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 29950 2500 34250 22050
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2650 850 7300 12850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 12850 7300 14450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2650 14450 7300 16550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4400 16550 7300 18950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4400 18950 8450 21850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5550 21850 8450 22300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4400 22300 8450 25200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 4400 25200 7300 30350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 8950 850 27000 7150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10550 7150 27000 8750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 8950 8750 27000 16550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 9950 16550 12850 18950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 15900 16550 18800 18950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 20600 16550 23500 18950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 9950 18950 14000 21850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 15900 18950 19950 21850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 20600 18950 24650 21850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 11100 21850 14000 22300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 17050 21850 19950 22300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 21750 21850 24650 22300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 9950 22300 14000 25200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 15900 22300 19950 25200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 20600 22300 24650 25200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 9950 25200 12850 30350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 15900 25200 18800 30350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 20600 25200 23500 30350
  incr _via_obs_cnt
}
set _m [$_db findMaster "ORND00"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 100 14200 5100 15150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 100 15150 6300 24500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 3400 3650 13900 5550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 3400 5550 14200 7950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6600 7950 14200 13550
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6700 13550 14200 13750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6700 13750 14100 15150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6600 15150 14100 15350
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 6600 15350 14200 24500
  incr _via_obs_cnt
}
set _m [$_db findMaster "TBUF00"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 4800 500 28750 2100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2600 2100 28750 7300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2600 7300 32850 11850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2600 11850 28750 12800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2600 12800 29100 14300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2600 14300 30000 23800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2600 23800 26000 25300
  incr _via_obs_cnt
}
set _m [$_db findMaster "TBUF01"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 6900 500 28750 2100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2600 2100 28750 7300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2600 7300 32850 11850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2600 11850 28750 12800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2600 12800 29150 14300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2600 14300 30000 25000
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2600 25000 26000 26300
  incr _via_obs_cnt
}
set _m [$_db findMaster "TINV00"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 6250 1650 16500 3450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -450 3450 16500 8150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -450 8150 13250 8650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -450 8650 12950 9300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -450 9300 1150 9400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 9300 12950 9400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5300 10150 9050 10250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10650 10150 12950 10250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 14550 10150 17100 10250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5300 10250 9050 10800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10650 10250 17100 10800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -450 10800 1150 10900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 10800 9050 10900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10650 10800 17100 10900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -450 10900 9050 11450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10650 10900 17100 11450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -450 11450 17100 22700
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 5300 22700 17100 24500
  incr _via_obs_cnt
}
set _m [$_db findMaster "TINV01"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 6250 1650 17450 3450
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -450 3450 17450 8150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -450 8150 14250 8650
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -450 8650 12850 9800
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -450 9800 1150 9850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 9800 12850 9850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -450 9850 1150 9900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 9850 8950 9900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10550 9850 12850 9900
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10850 10150 12850 10250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 14450 10150 15450 10250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10850 10250 15450 11300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -450 11300 1150 11400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 11300 7450 11400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10850 11300 15450 11400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -450 11400 7450 13250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 10850 11400 15450 13250
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l -450 13250 15450 23200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2700 23200 15450 26500
  incr _via_obs_cnt
}
set _m [$_db findMaster "TRAN00"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 2850 2050 15850 12750
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 12750 15850 14150
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 14150 11850 17500
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 17500 15850 22300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 2750 22300 11850 23400
  incr _via_obs_cnt
}
set _m [$_db findMaster "VDDCON"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_m2_l 700 7900 850 13250
  incr _m2_obs_cnt
}
set _m [$_db findMaster "VSSCON"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_m2_l 700 13300 850 19000
  incr _m2_obs_cnt
  odb::dbBox_create $_m $_m2_l 700 19000 3200 20000
  incr _m2_obs_cnt
}
set _m [$_db findMaster "XNR200"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 6050 400 37000 2950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 2950 42100 5850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 5850 37000 7950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 37800 5850 42100 7950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 7950 37000 17400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 17400 42100 22300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 22300 37000 23100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 23100 17900 25200
  incr _via_obs_cnt
}
set _m [$_db findMaster "XOR200"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 7900 400 37000 1100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 1100 37000 2950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 2950 42100 5850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 5850 37000 7950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 37800 5850 42100 7950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 7950 37000 17400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 17400 37000 19400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 37800 17400 42100 19400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 19400 42100 22300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 22300 37000 23100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 23100 17950 25200
  incr _via_obs_cnt
}
set _m [$_db findMaster "XOR300"]
if {$_m ne "NULL"} {
  odb::dbBox_create $_m $_via_l 7900 400 35400 1100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 49550 400 78650 1100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 1100 35400 2950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41800 1100 78650 2950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 2950 83750 5850
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 5850 78650 7950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 79450 5850 83750 7950
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 7950 78650 17400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 17400 78650 19400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 79450 17400 83750 19400
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 19400 83750 22300
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 22300 35400 23100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41800 22300 78650 23100
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 150 23100 17950 25200
  incr _via_obs_cnt
  odb::dbBox_create $_m $_via_l 41800 23100 59600 25200
  incr _via_obs_cnt
}
puts "Master OBS patch applied: $_via_obs_cnt via OBS + $_m2_obs_cnt metal2 OBS across masters."
