# Macro: {yaw, x, z}. Com al jugador de l'onada: la columna on podria sortir el genet, des de 6 blocs per sobre seu
# (crest/scan)
$execute rotated $(yaw) 0 positioned ^$(x) ^6 ^$(z) align xyz positioned ~0.5 ~ ~0.5 run function daisukes:modifiers/zombie_tsunami/crest/scan_start
