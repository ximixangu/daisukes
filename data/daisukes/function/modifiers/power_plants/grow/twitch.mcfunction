# Com a brot a punt d'arrencar-se: gira de cop cap a un costat o l'altre, treu alguna espurna i les fulles fan remor
execute store result storage daisukes:power_plants arg.yaw int 1 run random value -35..35
function daisukes:modifiers/power_plants/grow/jiggle with storage daisukes:power_plants arg
particle minecraft:happy_villager ~ ~0.5 ~ 0.15 0.2 0.15 0 1
scoreboard players operation #p daisukes.plant = @s daisukes.plant_s
scoreboard players operation #p daisukes.plant %= #2 daisukes.plant
execute if score #p daisukes.plant matches 0 run playsound minecraft:block.azalea_leaves.step hostile @a ~ ~ ~ 0.6 1.4
