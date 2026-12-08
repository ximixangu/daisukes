# Macro {s}, the slot. As on death: comes out at eye height (-0.3), upward (0.2) and in a random direction (up to 0.35
# per axis), and can't be picked up for 2 s
summon minecraft:item ~ ~1.3 ~ {Tags: ["daisukes.slip"], PickupDelay: 40, Motion: [0.0, 0.2, 0.0], Item: {id: "minecraft:stone", count: 1}}
$item replace entity @n[type=minecraft:item,tag=daisukes.slip] contents from entity @s $(s)
$item replace entity @s $(s) with minecraft:air
execute store result entity @n[type=minecraft:item,tag=daisukes.slip] Motion[0] double 0.001 run random value -350..350
execute store result entity @n[type=minecraft:item,tag=daisukes.slip] Motion[2] double 0.001 run random value -350..350
tag @e[type=minecraft:item,tag=daisukes.slip] remove daisukes.slip
