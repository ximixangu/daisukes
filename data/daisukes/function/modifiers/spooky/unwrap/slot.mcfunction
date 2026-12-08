# Macro {slot}. As a player, with the helper (sp_tmp) beside them: this slot's pumpkin moves to the helper, turns into
# what it kept (if nothing, the helper stays empty) and goes back to the slot
$item replace entity @n[type=minecraft:item_display,tag=daisukes.sp_tmp] contents from entity @s $(slot)
data modify entity @n[type=minecraft:item_display,tag=daisukes.sp_tmp] item set from entity @n[type=minecraft:item_display,tag=daisukes.sp_tmp] item.components."minecraft:custom_data".daisukes_pumpkin.helmet
execute if items entity @n[type=minecraft:item_display,tag=daisukes.sp_tmp] contents minecraft:carved_pumpkin[minecraft:custom_data~{daisukes_pumpkin: {}}] run item replace entity @n[type=minecraft:item_display,tag=daisukes.sp_tmp] contents with minecraft:air
$item replace entity @s $(slot) from entity @n[type=minecraft:item_display,tag=daisukes.sp_tmp] contents
