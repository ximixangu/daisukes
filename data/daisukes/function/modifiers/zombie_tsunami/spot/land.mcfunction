# Com a jugador, en un lloc de terra on cap un zombi: #kind 1, o 3 si es al desert. A 10 blocs o menys d'algun jugador
# (ni de cap altre) no en surt cap: no serveix. Si serveix, #ok. En mode prova (#probe, wave/aim) nomes es diu aixo;
# si no, en surt un (horde/land) i compta per a l'onada (#spawned)
scoreboard players set #kind daisukes.zt 1
execute if biome ~ ~ ~ minecraft:desert run scoreboard players set #kind daisukes.zt 3
execute if entity @e[type=minecraft:player,gamemode=!spectator,distance=..10] run return 0
scoreboard players set #ok daisukes.zt 1
execute if score #probe daisukes.zt matches 1 run return 1
scoreboard players add #spawned daisukes.zt 1
function daisukes:modifiers/zombie_tsunami/horde/land
