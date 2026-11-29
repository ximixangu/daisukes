# Com a jugador: el wither del nivell #l (1-6) durant 3 s, o cap si #l es 0. Es torna a donar quan canvia de nivell o
# quan en queda 1 s, no cada tick: renovat cada tick, feia el mateix mal a tots els nivells
effect clear @s minecraft:wither
execute if score #l daisukes.covid matches 1 run effect give @s minecraft:wither 3 0 true
execute if score #l daisukes.covid matches 2 run effect give @s minecraft:wither 3 1 true
execute if score #l daisukes.covid matches 3 run effect give @s minecraft:wither 3 2 true
execute if score #l daisukes.covid matches 4 run effect give @s minecraft:wither 3 3 true
execute if score #l daisukes.covid matches 5 run effect give @s minecraft:wither 3 4 true
execute if score #l daisukes.covid matches 6 run effect give @s minecraft:wither 3 5 true
scoreboard players operation @s daisukes.covid_w = #l daisukes.covid
