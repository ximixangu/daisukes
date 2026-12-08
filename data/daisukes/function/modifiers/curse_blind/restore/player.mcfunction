# As a player, where they are: whatever they carry that looks like a structure void without being one goes back to
# normal, cursor, crafting grid and ender chest included. A helper item_display (cb_tmp) does the work, then goes away
execute unless items entity @s container.* *[minecraft:item_model="minecraft:structure_void"] unless items entity @s armor.* *[minecraft:item_model="minecraft:structure_void"] unless items entity @s weapon.offhand *[minecraft:item_model="minecraft:structure_void"] unless items entity @s player.cursor *[minecraft:item_model="minecraft:structure_void"] unless items entity @s player.crafting.* *[minecraft:item_model="minecraft:structure_void"] unless items entity @s enderchest.* *[minecraft:item_model="minecraft:structure_void"] run return 0
execute summon minecraft:item_display run tag @s add daisukes.cb_tmp
function daisukes:modifiers/curse_blind/restore/player_slots
kill @n[type=minecraft:item_display,tag=daisukes.cb_tmp]
