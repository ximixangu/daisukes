# Com a jugador, on es: prova la direccio #yaw. Hi ha lloc per a un zombi a uns 20 blocs en aquella direccio? (la
# columna del mig, spot/scan en mode prova). Si n'hi ha, es la bona; si no, la seguent en creu (+90 graus)
execute store result storage daisukes:zombie_tsunami arg.yaw int 1 run scoreboard players get #yaw daisukes.zt
scoreboard players set #ok daisukes.zt 0
function daisukes:modifiers/zombie_tsunami/wave/aim_at with storage daisukes:zombie_tsunami arg
execute if score #ok daisukes.zt matches 1 run return run scoreboard players operation @s daisukes.zt_dir = #yaw daisukes.zt
scoreboard players add #yaw daisukes.zt 90
scoreboard players operation #yaw daisukes.zt %= #360 daisukes.zt
scoreboard players remove #tries daisukes.zt 1
execute if score #tries daisukes.zt matches 1.. run function daisukes:modifiers/zombie_tsunami/wave/aim_try
