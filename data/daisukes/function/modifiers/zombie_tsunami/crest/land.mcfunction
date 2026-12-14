# As the wave's player, where the rider fits, on land. Not within 12 blocks of any player. In the desert, a husk on a
# camel husk (camel); elsewhere, a zombie on a zombie horse (horse)
execute if entity @e[type=minecraft:player,gamemode=!spectator,distance=..12] run return 0
scoreboard players set #ok daisukes.zt 1
scoreboard players add #spawned daisukes.zt 1
execute if biome ~ ~ ~ minecraft:desert run return run function daisukes:modifiers/zombie_tsunami/crest/camel
function daisukes:modifiers/zombie_tsunami/crest/horse
