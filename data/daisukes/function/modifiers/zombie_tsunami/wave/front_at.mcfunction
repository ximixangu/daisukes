# Macro: {yaw, x, z}. Com al jugador de l'onada: la columna a z blocs en la direccio de l'onada i x a un costat, des de
# 6 blocs per sobre seu (spot/scan)
$execute rotated $(yaw) 0 positioned ^$(x) ^6 ^$(z) align xyz positioned ~0.5 ~ ~0.5 run function daisukes:modifiers/zombie_tsunami/spot/scan_start
