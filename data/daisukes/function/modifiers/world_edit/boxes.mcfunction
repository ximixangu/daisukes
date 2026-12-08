# Live boxes: countdown, warnings and swap. Blue ones first (they do the swap and take their red one along), then any
# red ones left. #live counts the remaining ones again
scoreboard players set #live daisukes.we 0
execute as @e[type=minecraft:marker,tag=daisukes.we_blue] at @s run function daisukes:modifiers/world_edit/box/tick_blue
execute as @e[type=minecraft:marker,tag=daisukes.we_red] at @s run function daisukes:modifiers/world_edit/box/tick_red
