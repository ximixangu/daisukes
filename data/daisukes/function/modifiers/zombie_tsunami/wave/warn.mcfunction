# As a player, where they are: #warn ticks left for their wave. Where it will come from is picked (aim) and the
# first groans are heard, far away, from that side (warn_at), or from all around (warn_all). If there's nowhere to
# stand, this wave won't come and nothing is heard (-2). On peaceful there are no zombies: nothing either
execute store result score #diff daisukes.zt run difficulty
execute if score #diff daisukes.zt matches 0 run return run scoreboard players set @s daisukes.zt_dir -2
function daisukes:modifiers/zombie_tsunami/wave/aim
execute if score @s daisukes.zt_dir matches -2 run return 0
execute unless score @s daisukes.zt_dir matches 0.. run return run function daisukes:modifiers/zombie_tsunami/wave/warn_all
execute store result storage daisukes:zombie_tsunami arg.yaw int 1 run scoreboard players get @s daisukes.zt_dir
function daisukes:modifiers/zombie_tsunami/wave/warn_at with storage daisukes:zombie_tsunami arg
