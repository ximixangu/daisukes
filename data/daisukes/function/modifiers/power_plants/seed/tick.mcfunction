# Com a gra de polvora, on es (cada tick). Si fa 10 s que corre (a l'aigua, enganxat...), queda com a polvora normal. A
# terra, va germinant (espurnes verdes) i, al cap de #take_root ticks, arrela (seed/root)
scoreboard players add @s daisukes.plant_a 1
execute if score @s daisukes.plant_a matches 200.. run return run function daisukes:modifiers/power_plants/seed/release
execute unless predicate daisukes:power_plants/on_ground run return 0
scoreboard players add @s daisukes.plant_t 1
execute if score @s daisukes.plant_t >= #take_root daisukes.plant run return run function daisukes:modifiers/power_plants/seed/root
scoreboard players operation #p daisukes.plant = @s daisukes.plant_t
scoreboard players operation #p daisukes.plant %= #10 daisukes.plant
execute if score #p daisukes.plant matches 0 run particle minecraft:happy_villager ~ ~0.15 ~ 0.05 0.05 0.05 0 1
