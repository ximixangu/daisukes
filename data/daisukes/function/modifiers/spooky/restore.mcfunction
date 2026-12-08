# As a player, where they are (the modifier ended, or they return from being offline): the head pumpkin turns back into
# what it kept (or nothing), and so do the ones in the inventory. A helper item_display (sp_tmp) does the work
execute unless items entity @s armor.head minecraft:carved_pumpkin[minecraft:custom_data~{daisukes_pumpkin: {}}] unless items entity @s container.* minecraft:carved_pumpkin[minecraft:custom_data~{daisukes_pumpkin: {}}] unless items entity @s weapon.offhand minecraft:carved_pumpkin[minecraft:custom_data~{daisukes_pumpkin: {}}] run return 0
execute summon minecraft:item_display run tag @s add daisukes.sp_tmp
execute if items entity @s armor.head minecraft:carved_pumpkin[minecraft:custom_data~{daisukes_pumpkin: {}}] run function daisukes:modifiers/spooky/unwrap/slot {slot: "armor.head"}
function daisukes:modifiers/spooky/unwrap/inventory
kill @n[type=minecraft:item_display,tag=daisukes.sp_tmp]
