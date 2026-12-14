# Macro: {ryaw, rz}. As the wave's player: the column rz blocks away in direction ryaw, from 6 blocks above them
# (spot/scan)
$execute rotated $(ryaw) 0 positioned ^ ^6 ^$(rz) align xyz positioned ~0.5 ~ ~0.5 run function daisukes:modifiers/zombie_tsunami/spot/scan_start
