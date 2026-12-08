# Com a brot que acaba d'arribar a la mida d'un creeper, on es: s'arrenca de terra d'un salt i va a per tu. Ja te la vida,
# la velocitat i l'esclat d'un creeper normal (fase 1), et veu de lluny (cfg.follow) i, si el mates, deixa polvora
tag @s remove daisukes.plant_root
tag @s add daisukes.plant_grown
scoreboard players set @s daisukes.plant_g 1
function daisukes:modifiers/power_plants/grow/stage
function daisukes:modifiers/power_plants/grow/follow with storage daisukes:power_plants cfg
data remove entity @s DeathLootTable
data merge entity @s {NoAI: false, Health: 1024.0f, Motion: [0.0d, 0.32d, 0.0d]}
particle minecraft:block{block_state: "minecraft:rooted_dirt"} ~ ~0.2 ~ 0.4 0.15 0.4 0 30
particle minecraft:happy_villager ~ ~1 ~ 0.4 0.6 0.4 0 12
playsound minecraft:block.rooted_dirt.break hostile @a ~ ~ ~ 1.2 0.7
playsound minecraft:block.roots.break hostile @a ~ ~ ~ 1.2 0.6
playsound minecraft:item.hoe.till hostile @a ~ ~ ~ 1 0.8
