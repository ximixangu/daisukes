# As the chosen player, on the block. Which block is it? It's "mined" (loot) with a silk touch netherite pickaxe inside a
# temporary item_display (cursable only has blocks that drop themselves this way)
summon minecraft:item_display ~ ~-1 ~ {Tags: ["daisukes.lava_probe"]}
loot replace entity @n[type=minecraft:item_display,tag=daisukes.lava_probe] contents mine ~ ~-1 ~ minecraft:netherite_pickaxe[minecraft:enchantments={"minecraft:silk_touch": 1}]
data modify storage daisukes:lava new set from entity @n[type=minecraft:item_display,tag=daisukes.lava_probe] item.id
kill @e[type=minecraft:item_display,tag=daisukes.lava_probe]
execute unless data storage daisukes:lava new run return fail

# For the "near <player>" text
tag @s add daisukes.lava_chosen

# The chosen block bursts: a column of fire and dust of the same block
particle minecraft:flame ~ ~0.6 ~ 0.1 0.6 0.1 0.02 25
particle minecraft:lava ~ ~0.2 ~ 0.2 0 0.2 0 6
function daisukes:modifiers/lava_roulette/landing with storage daisukes:lava
