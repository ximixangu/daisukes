# Com a gra de polvora que fa #take_root ticks que es a terra, on es. Arrela si no es pacific, si hi cap (topalls a 48
# blocs, com les mates) i si es sobre terra de veritat amb lloc al damunt (com les mates, pero sense mirar si hi ha
# jugadors a prop). Si no, queda com a polvora normal
execute if score #diff daisukes.plant matches 0 run return run function daisukes:modifiers/power_plants/seed/release
execute store result score #n daisukes.plant if entity @e[type=minecraft:creeper,tag=daisukes.plant_root,distance=..48]
execute if score #n daisukes.plant >= #roots_max daisukes.plant run return run function daisukes:modifiers/power_plants/seed/release
execute store result score #n daisukes.plant if entity @e[type=minecraft:creeper,tag=daisukes.plant,distance=..48]
execute if score #n daisukes.plant >= #garden_max daisukes.plant run return run function daisukes:modifiers/power_plants/seed/release
execute align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #daisukes:power_plants/open if block ~ ~1 ~ #daisukes:power_plants/open if block ~ ~-1 ~ #daisukes:power_plants/soil unless entity @e[type=minecraft:creeper,tag=daisukes.plant,distance=..0.9] run return run function daisukes:modifiers/power_plants/seed/sprout
function daisukes:modifiers/power_plants/seed/release
