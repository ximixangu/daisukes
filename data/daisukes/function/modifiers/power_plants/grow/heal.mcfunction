# As a garden creeper with more max health (#h1, in hundredths): its health goes up by the same
execute store result score #h daisukes.plant run data get entity @s Health 100
scoreboard players operation #h daisukes.plant += #h1 daisukes.plant
execute store result entity @s Health float 0.01 run scoreboard players get #h daisukes.plant
