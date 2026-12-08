# Com al jugador de l'onada, on hi cap el genet, a terra. A 12 blocs o menys d'algun jugador, no. Al desert, un husk
# sobre un camell husk (camel); a la resta, un zombi sobre un cavall zombi (horse)
execute if entity @e[type=minecraft:player,gamemode=!spectator,distance=..12] run return 0
scoreboard players set #ok daisukes.zt 1
scoreboard players add #spawned daisukes.zt 1
execute if biome ~ ~ ~ minecraft:desert run return run function daisukes:modifiers/zombie_tsunami/crest/camel
function daisukes:modifiers/zombie_tsunami/crest/horse
