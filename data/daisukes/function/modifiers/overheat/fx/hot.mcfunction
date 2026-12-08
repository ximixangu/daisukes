# As a very hot player (from 80 % until igniting), at their feet. A single roll per tick: more sweat (~2 drops per
# second), smoke from the head (~2 per second) and, now and then, a crackle only they hear
execute store result score #r daisukes.heat run random value 1..40
execute if score #r daisukes.heat matches 1..4 run particle minecraft:falling_water ~ ~1.45 ~ 0.22 0.1 0.22 0 1
execute if score #r daisukes.heat matches 5..8 run particle minecraft:smoke ~ ~1.85 ~ 0.15 0.05 0.15 0.005 1
execute if score #r daisukes.heat matches 9 run playsound minecraft:block.campfire.crackle player @s ~ ~ ~ 0.5 1.2
