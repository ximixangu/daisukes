# Macro: {yaw, x, z}. As the wave's player: the column where the rider could come out, from 6 blocks above them
# (crest/scan)
$execute rotated $(yaw) 0 positioned ^$(x) ^6 ^$(z) align xyz positioned ~0.5 ~ ~0.5 run function daisukes:modifiers/zombie_tsunami/crest/scan_start
