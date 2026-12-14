# As a gunpowder grain, where it is (every tick). If it has been moving for 10 s (in water, stuck...), it stays as
# normal gunpowder. On the ground, it germinates (green sparks) and, after #take_root ticks, takes root (seed/root)
scoreboard players add @s daisukes.plant_a 1
execute if score @s daisukes.plant_a matches 200.. run return run function daisukes:modifiers/power_plants/seed/release
execute unless predicate daisukes:power_plants/on_ground run return 0
scoreboard players add @s daisukes.plant_t 1
execute if score @s daisukes.plant_t >= #take_root daisukes.plant run return run function daisukes:modifiers/power_plants/seed/root
scoreboard players operation #p daisukes.plant = @s daisukes.plant_t
scoreboard players operation #p daisukes.plant %= #10 daisukes.plant
execute if score #p daisukes.plant matches 0 run particle minecraft:happy_villager ~ ~0.15 ~ 0.05 0.05 0.05 0 1
