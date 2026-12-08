# Com a jugador: el passadis en direccio #ray, des de 12-18 blocs (ray_at). Si no hi ha lloc, el seguent, 45 graus mes
# enlla
execute store result storage daisukes:zombie_tsunami arg.ray int 1 run scoreboard players get #ray daisukes.zt
execute store result storage daisukes:zombie_tsunami arg.rd int 1 run random value 12..18
function daisukes:modifiers/zombie_tsunami/wave/ray_at with storage daisukes:zombie_tsunami arg
execute if score #ok daisukes.zt matches 1 run return 1
scoreboard players add #ray daisukes.zt 45
scoreboard players operation #ray daisukes.zt %= #360 daisukes.zt
scoreboard players remove #rays daisukes.zt 1
execute if score #rays daisukes.zt matches 1.. run function daisukes:modifiers/zombie_tsunami/wave/rays_loop
