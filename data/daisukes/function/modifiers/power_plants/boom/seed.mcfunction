# A gunpowder grain (a normal item, which can be picked up). Age -32768: it doesn't despawn and doesn't merge with
# the ones next to it (each grain takes root on its own). Every tick: seed/tick
summon minecraft:item ~ ~0.5 ~ {Item: {id: "minecraft:gunpowder", count: 1}, Age: -32768s, PickupDelay: 10s, Tags: ["daisukes.plant_seed", "daisukes.plant_new"]}
execute as @e[type=minecraft:item,tag=daisukes.plant_new,distance=..2] run function daisukes:modifiers/power_plants/boom/fling
scoreboard players remove #left daisukes.plant 1
execute if score #left daisukes.plant matches 1.. run function daisukes:modifiers/power_plants/boom/seed
