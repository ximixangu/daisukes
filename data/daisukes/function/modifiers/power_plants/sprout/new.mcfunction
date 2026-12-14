# At the block center where a sprout comes up (a patch, or a gunpowder grain taking root): a small creeper with
# no AI (sprout/summon)
function daisukes:modifiers/power_plants/sprout/summon with storage daisukes:power_plants cfg
execute as @e[type=minecraft:creeper,tag=daisukes.plant_new,distance=..1] run function daisukes:modifiers/power_plants/sprout/init
particle minecraft:happy_villager ~ ~0.3 ~ 0.3 0.2 0.3 0 8
particle minecraft:block{block_state: "minecraft:rooted_dirt"} ~ ~0.1 ~ 0.2 0.05 0.2 0 10
