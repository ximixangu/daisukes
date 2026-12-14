# As a player: wither of level #l (1-6) for 3 s, or none if #l is 0. Given again when the level changes or when 1 s is
# left, not every tick: renewed every tick, it did the same damage at every level
effect clear @s minecraft:wither
execute if score #l daisukes.contagion matches 1 run effect give @s minecraft:wither 3 0 true
execute if score #l daisukes.contagion matches 2 run effect give @s minecraft:wither 3 1 true
execute if score #l daisukes.contagion matches 3 run effect give @s minecraft:wither 3 2 true
execute if score #l daisukes.contagion matches 4 run effect give @s minecraft:wither 3 3 true
execute if score #l daisukes.contagion matches 5 run effect give @s minecraft:wither 3 4 true
execute if score #l daisukes.contagion matches 6 run effect give @s minecraft:wither 3 5 true
scoreboard players operation @s daisukes.contagion_w = #l daisukes.contagion
