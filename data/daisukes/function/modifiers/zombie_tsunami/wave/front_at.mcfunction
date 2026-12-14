# Macro: {yaw, x, z}. As the wave's player: the column z blocks away in the wave's direction and x to one side,
# from 6 blocks above them (spot/scan)
$execute rotated $(yaw) 0 positioned ^$(x) ^6 ^$(z) align xyz positioned ~0.5 ~ ~0.5 run function daisukes:modifiers/zombie_tsunami/spot/scan_start
