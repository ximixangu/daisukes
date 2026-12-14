# As a player, where they are: where their wave will come from (daisukes.zt_dir, in degrees). A random direction,
# 90-270 degrees from the previous wave's (so they don't always arrive from the same side), where some 20 blocks
# away there's ground (or water, in the Overworld) to stand on. 4 are tried, in a cross (aim_try). If none works (a
# cliff, a cave...), the direction of a corridor with room (rays: tunnels, mines). If not that either, -1: the wave
# will come from all around, if there's room on some side (aim_around). If there's none anywhere (perched 20 blocks
# above the ground, for example), -2: it won't come
execute store result score #yaw daisukes.zt run random value 0..359
execute if score @s daisukes.zt_dir matches 0.. store result score #yaw daisukes.zt run random value 90..270
execute if score @s daisukes.zt_dir matches 0.. run scoreboard players operation #yaw daisukes.zt += @s daisukes.zt_dir
scoreboard players operation #yaw daisukes.zt %= #360 daisukes.zt
scoreboard players set @s daisukes.zt_dir -1
scoreboard players set #kind daisukes.zt 0
scoreboard players set #tries daisukes.zt 4
scoreboard players set #probe daisukes.zt 1
function daisukes:modifiers/zombie_tsunami/wave/aim_try
scoreboard players set #ok daisukes.zt 0
execute unless score @s daisukes.zt_dir matches 0.. run function daisukes:modifiers/zombie_tsunami/wave/rays
execute unless score @s daisukes.zt_dir matches 0.. if score #ok daisukes.zt matches 1 run scoreboard players operation @s daisukes.zt_dir = #ray daisukes.zt
execute unless score @s daisukes.zt_dir matches 0.. run function daisukes:modifiers/zombie_tsunami/wave/aim_around
scoreboard players set #probe daisukes.zt 0

# Voice of the groans: that of the ones coming. Zombies; drowned if they come by water, husks if they come through
# the desert (if it's not known where from, the desert is where you are) and zombified piglins in the Nether
scoreboard players set @s daisukes.zt_v 1
execute if score #kind daisukes.zt matches 2 run scoreboard players set @s daisukes.zt_v 2
execute if score #kind daisukes.zt matches 3 run scoreboard players set @s daisukes.zt_v 3
execute if score #kind daisukes.zt matches 0 if biome ~ ~ ~ minecraft:desert run scoreboard players set @s daisukes.zt_v 3
execute if dimension minecraft:the_nether run scoreboard players set @s daisukes.zt_v 4
