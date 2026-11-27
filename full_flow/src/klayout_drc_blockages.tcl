# Core metal2 blockages + OS0209 silicon-number block keepout
set _blk [ord::get_db_block]
set _tech [ord::get_db_tech]
set _m1_l  [$_tech findLayer "metal1"]
set _m2_l  [$_tech findLayer "metal2"]
set _via_l [$_tech findLayer "via"]

# Core metal2 blockages
odb::dbObstruction_create $_blk $_m2_l 3054000 3686000 3057500 3688000
odb::dbObstruction_create $_blk $_m2_l 3207000 3741500 3213000 3743500
odb::dbObstruction_create $_blk $_m2_l 3268500 1478000 3270200 1481000
odb::dbObstruction_create $_blk $_m2_l 2133800 1281500 2137000 1283500

# OS0209 silicon-number block keepout at (500,350; 770,410) um
odb::dbObstruction_create $_blk $_m1_l  490000 340000 780000 420000
odb::dbObstruction_create $_blk $_m2_l  490000 340000 780000 420000
odb::dbObstruction_create $_blk $_via_l 490000 340000 780000 420000
