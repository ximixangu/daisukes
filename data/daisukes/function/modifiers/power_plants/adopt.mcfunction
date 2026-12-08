# Com a creeper normal a prop d'un jugador (cada segon): entra al jardi, arrencat i de la mida que tingui (com a minim la
# d'un creeper normal, i com a molt #max_size), amb la fase que li toca. Els que tenen nom o no tenen IA (de decoracio,
# d'un altre pack...) no s'hi toquen
execute if data entity @s {NoAI: true} run return run tag @s add daisukes.plant_skip
execute if data entity @s CustomName run return run tag @s add daisukes.plant_skip
tag @s add daisukes.plant
tag @s add daisukes.plant_grown
execute store result score @s daisukes.plant_s run attribute @s minecraft:scale base get 100
execute if score @s daisukes.plant_s matches ..99 run scoreboard players set @s daisukes.plant_s 100
execute if score @s daisukes.plant_s > #max_size daisukes.plant run scoreboard players operation @s daisukes.plant_s = #max_size daisukes.plant
scoreboard players set @s daisukes.plant_g 1
execute if score @s daisukes.plant_s >= #stage2 daisukes.plant run scoreboard players set @s daisukes.plant_g 2
execute if score @s daisukes.plant_s >= #stage3 daisukes.plant run scoreboard players set @s daisukes.plant_g 3
execute if data entity @s {powered: true} run tag @s add daisukes.plant_charged
function daisukes:modifiers/power_plants/grow/stage
