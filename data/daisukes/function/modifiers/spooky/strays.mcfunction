# As a player with a pumpkin in the inventory or the offhand (in creative it can be taken off the head), where they are:
# each one turns back into what it kept, or disappears if it kept nothing. A helper item_display (sp_tmp) does the work
execute summon minecraft:item_display run tag @s add daisukes.sp_tmp
function daisukes:modifiers/spooky/unwrap/inventory
kill @n[type=minecraft:item_display,tag=daisukes.sp_tmp]
