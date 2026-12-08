# Com al jugador de l'onada: un lloc del front a l'atzar (front_at). Si no n'hi ha, un altre, fins a #tries
execute store result storage daisukes:zombie_tsunami arg.x int 1 run random value -12..12
execute store result storage daisukes:zombie_tsunami arg.z int 1 run random value 17..23
function daisukes:modifiers/zombie_tsunami/wave/front_at with storage daisukes:zombie_tsunami arg
scoreboard players remove #tries daisukes.zt 1
execute if score #ok daisukes.zt matches 0 if score #tries daisukes.zt matches 1.. run function daisukes:modifiers/zombie_tsunami/wave/front
