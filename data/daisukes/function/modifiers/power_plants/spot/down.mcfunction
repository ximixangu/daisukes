# Al centre d'un bloc candidat (on anirien els peus del brot). Hi ha d'haver lloc (aquest bloc i el de sobre, oberts),
# terra de veritat a sota, cap altre brot i cap jugador a menys de 3 blocs. Si no, i encara es aire, baixa un bloc
# (fins a #down_max). #mode diu de qui es el lloc: 1 primer brot de la mata, 2 un altre de la mateixa mata
execute if block ~ ~ ~ #daisukes:power_plants/open if block ~ ~1 ~ #daisukes:power_plants/open if block ~ ~-1 ~ #daisukes:power_plants/soil unless entity @e[type=minecraft:creeper,tag=daisukes.plant,distance=..0.9] unless entity @e[type=minecraft:player,gamemode=!spectator,distance=..3] run return run function daisukes:modifiers/power_plants/spot/found
execute unless block ~ ~ ~ #daisukes:power_plants/open run return 0
scoreboard players add #down daisukes.plant 1
execute if score #down daisukes.plant >= #down_max daisukes.plant run return 0
execute positioned ~ ~-1 ~ run function daisukes:modifiers/power_plants/spot/down
