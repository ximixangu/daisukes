# Com a creeper del jardi que te mes vida maxima (#h1, en centesimes): la vida puja el mateix
execute store result score #h daisukes.plant run data get entity @s Health 100
scoreboard players operation #h daisukes.plant += #h1 daisukes.plant
execute store result entity @s Health float 0.01 run scoreboard players get #h daisukes.plant
