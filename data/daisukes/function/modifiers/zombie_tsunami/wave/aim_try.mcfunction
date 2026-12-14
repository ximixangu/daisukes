# As a player, where they are: it tries direction #yaw. Is there room for a zombie some 20 blocks away that way?
# (the middle column, spot/scan in probe mode). If so, that's the one; if not, the next one in the cross (+90
# degrees)
execute store result storage daisukes:zombie_tsunami arg.yaw int 1 run scoreboard players get #yaw daisukes.zt
scoreboard players set #ok daisukes.zt 0
function daisukes:modifiers/zombie_tsunami/wave/aim_at with storage daisukes:zombie_tsunami arg
execute if score #ok daisukes.zt matches 1 run return run scoreboard players operation @s daisukes.zt_dir = #yaw daisukes.zt
scoreboard players add #yaw daisukes.zt 90
scoreboard players operation #yaw daisukes.zt %= #360 daisukes.zt
scoreboard players remove #tries daisukes.zt 1
execute if score #tries daisukes.zt matches 1.. run function daisukes:modifiers/zombie_tsunami/wave/aim_try
