# Everything loaded that looks like a structure void without being one goes back to normal: players (inventory,
# cursor, crafting grid, ender chest), ground items and what frames, armor stands, allays, mannequins and mobs hold.
# Whatever stayed in chests or unloaded chunks goes back to normal when it comes back (leftovers)
execute as @a at @s run function daisukes:modifiers/curse_blind/restore/player
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:item_model="minecraft:structure_void"] unless items entity @s contents minecraft:structure_void run function daisukes:modifiers/curse_blind/restore/ground
execute as @e[type=!minecraft:player,type=!minecraft:item] at @s run function daisukes:modifiers/curse_blind/restore/holder
kill @e[type=minecraft:item_display,tag=daisukes.cb_tmp]
