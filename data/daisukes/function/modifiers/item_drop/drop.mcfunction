# As a player, at their feet. The item in hand flies off where they look, as if thrown
summon minecraft:item ~ ~1.3 ~ {Tags: ["daisukes.slip"], PickupDelay: 30, Item: {id: "minecraft:stone", count: 1}}
item replace entity @n[type=minecraft:item,tag=daisukes.slip] contents from entity @s weapon.mainhand
item replace entity @s weapon.mainhand with minecraft:air

# Velocity: a temporary marker at their feet with their rotation measures where ^ ^0.1 ^0.35 ends up
execute summon minecraft:marker run function daisukes:modifiers/item_drop/aim

tag @e[type=minecraft:item,tag=daisukes.slip] remove daisukes.slip
