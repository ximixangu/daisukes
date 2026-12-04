# Macro {s}, la ranura
summon minecraft:item ~ ~1.3 ~ {Tags: ["daisukes.trivia_new"], PickupDelay: 40, Motion: [0.0, 0.25, 0.0], Item: {id: "minecraft:stone", count: 1}}
$item replace entity @n[type=minecraft:item,tag=daisukes.trivia_new] contents from entity @s $(s)
$item replace entity @s $(s) with minecraft:air
execute store result entity @n[type=minecraft:item,tag=daisukes.trivia_new] Motion[0] double 0.001 run random value -300..300
execute store result entity @n[type=minecraft:item,tag=daisukes.trivia_new] Motion[2] double 0.001 run random value -300..300
tag @e[type=minecraft:item,tag=daisukes.trivia_new] remove daisukes.trivia_new
playsound minecraft:block.sniffer_egg.plop player @a ~ ~ ~ 0.6 1.2
