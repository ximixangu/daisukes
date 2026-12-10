# Macro {s, v}: as a player, the item in slot s flies out (up, and up to v thousandths of a block per tick to each
# side), nobody can pick it up for 3 s, and #thrown counts it. An empty slot or another modifier's item (custom_data)
# stays
$execute unless items entity @s $(s) *[!minecraft:custom_data] run return 0
summon minecraft:item ~ ~1.3 ~ {Tags: ["daisukes.trivia_new"], PickupDelay: 60, Motion: [0.0, 0.3, 0.0], Item: {id: "minecraft:stone", count: 1}}
$execute store success score #ok daisukes.trivia run item replace entity @n[type=minecraft:item,tag=daisukes.trivia_new] contents from entity @s $(s)
$execute if score #ok daisukes.trivia matches 1 run item replace entity @s $(s) with minecraft:air
$execute store result entity @n[type=minecraft:item,tag=daisukes.trivia_new] Motion[0] double 0.001 run random value -$(v)..$(v)
$execute store result entity @n[type=minecraft:item,tag=daisukes.trivia_new] Motion[2] double 0.001 run random value -$(v)..$(v)
execute if score #ok daisukes.trivia matches 0 run kill @e[type=minecraft:item,tag=daisukes.trivia_new]
tag @e[type=minecraft:item,tag=daisukes.trivia_new] remove daisukes.trivia_new
execute if score #ok daisukes.trivia matches 1 run scoreboard players add #thrown daisukes.trivia 1
playsound minecraft:block.sniffer_egg.plop player @a ~ ~ ~ 0.6 1.2
