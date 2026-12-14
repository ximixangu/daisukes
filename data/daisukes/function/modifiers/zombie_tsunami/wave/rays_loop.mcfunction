# As a player: the corridor in direction #ray, from 12-18 blocks (ray_at). If there's no room, the next one, 45
# degrees further
execute store result storage daisukes:zombie_tsunami arg.ray int 1 run scoreboard players get #ray daisukes.zt
execute store result storage daisukes:zombie_tsunami arg.rd int 1 run random value 12..18
function daisukes:modifiers/zombie_tsunami/wave/ray_at with storage daisukes:zombie_tsunami arg
execute if score #ok daisukes.zt matches 1 run return 1
scoreboard players add #ray daisukes.zt 45
scoreboard players operation #ray daisukes.zt %= #360 daisukes.zt
scoreboard players remove #rays daisukes.zt 1
execute if score #rays daisukes.zt matches 1.. run function daisukes:modifiers/zombie_tsunami/wave/rays_loop
