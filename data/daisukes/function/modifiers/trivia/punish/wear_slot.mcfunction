# Macro {s}: as a player, the item in slot s loses a quarter of its durability, and #worn counts it
$execute unless items entity @s $(s) *[minecraft:max_damage,!minecraft:unbreakable,!minecraft:glider,!minecraft:custom_data] run return 0
$item modify entity @s $(s) {function: "minecraft:set_damage", damage: -0.25, add: true}
scoreboard players add #worn daisukes.trivia 1
