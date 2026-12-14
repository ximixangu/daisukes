# As a player, where they are: #bang ticks left for their wave. A door slam and more groans, closer now, from the
# side it will come from (rumble_at) or from all around (rumble_all). If it won't come (-2) or on peaceful, nothing
execute if score @s daisukes.zt_dir matches -2 run return 0
execute store result score #diff daisukes.zt run difficulty
execute if score #diff daisukes.zt matches 0 run return 0
execute unless score @s daisukes.zt_dir matches 0.. run return run function daisukes:modifiers/zombie_tsunami/wave/rumble_all
execute store result storage daisukes:zombie_tsunami arg.yaw int 1 run scoreboard players get @s daisukes.zt_dir
function daisukes:modifiers/zombie_tsunami/wave/rumble_at with storage daisukes:zombie_tsunami arg
