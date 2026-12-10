# Macro {s}: as a player, the food in slot s turns into rotten flesh, and #rotten counts it. Food is what has a food
# component and can be eaten (a bucket of fish has the first but not the second)
$execute unless items entity @s $(s) *[minecraft:food,minecraft:consumable,!minecraft:custom_data] run return 0
$execute if items entity @s $(s) minecraft:golden_apple run return 0
$execute if items entity @s $(s) minecraft:enchanted_golden_apple run return 0
$execute if items entity @s $(s) minecraft:rotten_flesh run return 0
$item modify entity @s $(s) {function: "minecraft:set_item", item: "minecraft:rotten_flesh"}
scoreboard players add #rotten daisukes.trivia 1
