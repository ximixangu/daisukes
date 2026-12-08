# As a player: every slot with an item that still looks normal (neither structure void nor invisible, like Junk
# Magnet's glass) starts looking like a structure void. Whole groups are checked first, single slots only if needed
execute if items entity @s container.* *[minecraft:item_model,!minecraft:item_model="minecraft:structure_void",!minecraft:item_model="minecraft:air"] run function daisukes:modifiers/curse_blind/curse/container
execute if items entity @s armor.* *[minecraft:item_model,!minecraft:item_model="minecraft:structure_void",!minecraft:item_model="minecraft:air"] run function daisukes:modifiers/curse_blind/curse/armor
execute if items entity @s weapon.offhand *[minecraft:item_model,!minecraft:item_model="minecraft:structure_void",!minecraft:item_model="minecraft:air"] run item modify entity @s weapon.offhand daisukes:curse_blind/curse
execute if items entity @s player.cursor *[minecraft:item_model,!minecraft:item_model="minecraft:structure_void",!minecraft:item_model="minecraft:air"] run item modify entity @s player.cursor daisukes:curse_blind/curse
execute if items entity @s player.crafting.* *[minecraft:item_model,!minecraft:item_model="minecraft:structure_void",!minecraft:item_model="minecraft:air"] run function daisukes:modifiers/curse_blind/curse/crafting
