# Everything loaded goes back to how it was: each player's head (and inventory), pumpkins on the ground and the mobs,
# which become visible. Offline players and what was in unloaded chunks, when they come back (leftovers)
execute as @a at @s run function daisukes:modifiers/spooky/restore
execute as @e[type=minecraft:item] if items entity @s contents minecraft:carved_pumpkin[minecraft:custom_data~{daisukes_pumpkin: {}}] run function daisukes:modifiers/spooky/unwrap/ground
kill @e[type=minecraft:item_display,tag=daisukes.sp_tmp]
effect clear @e[tag=daisukes.sp_hid] minecraft:invisibility
tag @e[tag=daisukes.sp_hid] remove daisukes.sp_hid
tag @e[tag=daisukes.sp_seen] remove daisukes.sp_seen
