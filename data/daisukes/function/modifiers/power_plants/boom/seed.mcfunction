# Un gra de polvora (objecte normal, que es pot agafar). Age -32768: no desapareix i no s'ajunta amb els del costat
# (cada gra arrela per separat). Cada tick: seed/tick
summon minecraft:item ~ ~0.5 ~ {Item: {id: "minecraft:gunpowder", count: 1}, Age: -32768s, PickupDelay: 10s, Tags: ["daisukes.plant_seed", "daisukes.plant_new"]}
execute as @e[type=minecraft:item,tag=daisukes.plant_new,distance=..2] run function daisukes:modifiers/power_plants/boom/fling
scoreboard players remove #left daisukes.plant 1
execute if score #left daisukes.plant matches 1.. run function daisukes:modifiers/power_plants/boom/seed
