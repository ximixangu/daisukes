# As a gunpowder grain that has been on the ground for #take_root ticks, where it is. It takes root if it's not
# peaceful, if it fits (caps within 48 blocks, like patches) and if it's on real soil with room above (like patches,
# but without checking for players nearby). If not, it stays as normal gunpowder
execute if score #diff daisukes.plant matches 0 run return run function daisukes:modifiers/power_plants/seed/release
execute store result score #n daisukes.plant if entity @e[type=minecraft:creeper,tag=daisukes.plant_root,distance=..48]
execute if score #n daisukes.plant >= #roots_max daisukes.plant run return run function daisukes:modifiers/power_plants/seed/release
execute store result score #n daisukes.plant if entity @e[type=minecraft:creeper,tag=daisukes.plant,distance=..48]
execute if score #n daisukes.plant >= #garden_max daisukes.plant run return run function daisukes:modifiers/power_plants/seed/release
execute align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #daisukes:power_plants/open if block ~ ~1 ~ #daisukes:power_plants/open if block ~ ~-1 ~ #daisukes:power_plants/soil unless entity @e[type=minecraft:creeper,tag=daisukes.plant,distance=..0.9] run return run function daisukes:modifiers/power_plants/seed/sprout
function daisukes:modifiers/power_plants/seed/release
