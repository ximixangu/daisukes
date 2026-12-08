# Com al jugador de l'onada: un lloc al mig del front, a 18-22 blocs i fins a 4 a banda i banda (crest_at). Si no hi
# cap el genet, un altre, fins a #tries
execute store result storage daisukes:zombie_tsunami arg.x int 1 run random value -4..4
execute store result storage daisukes:zombie_tsunami arg.z int 1 run random value 18..22
function daisukes:modifiers/zombie_tsunami/wave/crest_at with storage daisukes:zombie_tsunami arg
scoreboard players remove #tries daisukes.zt 1
execute if score #ok daisukes.zt matches 0 if score #tries daisukes.zt matches 1.. run function daisukes:modifiers/zombie_tsunami/wave/crest_try
