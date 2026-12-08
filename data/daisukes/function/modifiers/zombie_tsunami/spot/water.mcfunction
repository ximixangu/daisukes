# Com a jugador, sota l'aigua, on hi cap un zombi: #kind 2. A 10 blocs o menys d'algun jugador no en surt cap: no
# serveix. Si serveix, #ok. En mode prova (#probe, wave/aim) nomes es diu aixo; si no, en surt un ofegat (amb el que
# porti, com sempre: de tant en tant, un trident) i compta per a l'onada (#spawned)
scoreboard players set #kind daisukes.zt 2
execute if entity @e[type=minecraft:player,gamemode=!spectator,distance=..10] run return 0
scoreboard players set #ok daisukes.zt 1
execute if score #probe daisukes.zt matches 1 run return 1
scoreboard players add #spawned daisukes.zt 1
execute summon minecraft:drowned run function daisukes:modifiers/zombie_tsunami/horde/join
