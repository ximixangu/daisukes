# Ray from the eyes, in 0.1 block steps (up to 6), through air, water or grass. Stops at the first solid block: if it's
# the placed one, it falls; otherwise nothing else is touched (never a block further away)
scoreboard players add #step daisukes.falling 1
execute if score #step daisukes.falling matches 61.. run return 0
execute unless block ~ ~ ~ #minecraft:replaceable align xyz positioned ~0.5 ~ ~0.5 run return run function daisukes:modifiers/falling_blocks/hit
execute positioned ^ ^ ^0.1 run function daisukes:modifiers/falling_blocks/ray
