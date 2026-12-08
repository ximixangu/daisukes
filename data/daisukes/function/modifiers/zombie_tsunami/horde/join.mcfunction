# Com a zombi de l'onada que acaba de sortir (o el genet que ja portava una muntura), on es: es de l'horda, amb
# #grace segons per trobar el jugador sol (second). Surt mirant el jugador de l'onada (tag daisukes.zt_me), en una
# bufada de fum com la dels generadors, i amb el que tenen els de l'horda (traits)
tag @s add daisukes.zt
scoreboard players operation @s daisukes.zt_g = #grace daisukes.zt
rotate @s facing entity @e[type=minecraft:player,tag=daisukes.zt_me,limit=1] eyes
function daisukes:modifiers/zombie_tsunami/horde/traits with storage daisukes:zombie_tsunami cfg
particle minecraft:poof ~ ~0.9 ~ 0.35 0.6 0.35 0.02 16
