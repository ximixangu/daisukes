# As a player, at a land spot where a zombie fits: #kind 1, or 3 if it's in the desert. Within 10 blocks of any
# player (this one or another), none comes out: no good. If it's good, #ok. In probe mode (#probe, wave/aim) only
# that is reported; if not, one comes out (horde/land) and counts for the wave (#spawned)
scoreboard players set #kind daisukes.zt 1
execute if biome ~ ~ ~ minecraft:desert run scoreboard players set #kind daisukes.zt 3
execute if entity @e[type=minecraft:player,gamemode=!spectator,distance=..10] run return 0
scoreboard players set #ok daisukes.zt 1
execute if score #probe daisukes.zt matches 1 run return 1
scoreboard players add #spawned daisukes.zt 1
function daisukes:modifiers/zombie_tsunami/horde/land
