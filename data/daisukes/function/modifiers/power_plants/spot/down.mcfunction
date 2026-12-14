# At the center of a candidate block (where the sprout's feet would go). There must be room (this block and the one
# above, open), real soil below, no other sprout and no player within 3 blocks. If not, and it's still air, it goes
# down a block (up to #down_max). #mode says whose spot it is: 1 the patch's first sprout, 2 another of that patch
execute if block ~ ~ ~ #daisukes:power_plants/open if block ~ ~1 ~ #daisukes:power_plants/open if block ~ ~-1 ~ #daisukes:power_plants/soil unless entity @e[type=minecraft:creeper,tag=daisukes.plant,distance=..0.9] unless entity @e[type=minecraft:player,gamemode=!spectator,distance=..3] run return run function daisukes:modifiers/power_plants/spot/found
execute unless block ~ ~ ~ #daisukes:power_plants/open run return 0
scoreboard players add #down daisukes.plant 1
execute if score #down daisukes.plant >= #down_max daisukes.plant run return 0
execute positioned ~ ~-1 ~ run function daisukes:modifiers/power_plants/spot/down
