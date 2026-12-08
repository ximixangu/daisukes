# Com al jugador de l'onada: un lloc a l'atzar a qualsevol banda, a 10-18 blocs (around_at). Si no n'hi ha, un altre,
# fins a #tries
execute store result storage daisukes:zombie_tsunami arg.ryaw int 1 run random value 0..359
execute store result storage daisukes:zombie_tsunami arg.rz int 1 run random value 10..18
function daisukes:modifiers/zombie_tsunami/wave/around_at with storage daisukes:zombie_tsunami arg
scoreboard players remove #tries daisukes.zt 1
execute if score #ok daisukes.zt matches 0 if score #tries daisukes.zt matches 1.. run function daisukes:modifiers/zombie_tsunami/wave/around
