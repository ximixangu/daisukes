# Macro: {ryaw, rz}. Com al jugador de l'onada: la columna a rz blocs en la direccio ryaw, des de 6 blocs per sobre
# seu (spot/scan)
$execute rotated $(ryaw) 0 positioned ^ ^6 ^$(rz) align xyz positioned ~0.5 ~ ~0.5 run function daisukes:modifiers/zombie_tsunami/spot/scan_start
