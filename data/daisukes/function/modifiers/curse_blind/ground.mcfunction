# Macro {r}. As a player, where they are: ground items within r blocks that still look normal. They're cursed before
# being picked up, so they stack with the ones the player has
$execute as @e[type=minecraft:item,distance=..$(r)] if items entity @s contents *[minecraft:item_model,!minecraft:item_model="minecraft:structure_void",!minecraft:item_model="minecraft:air"] run item modify entity @s contents daisukes:curse_blind/curse
