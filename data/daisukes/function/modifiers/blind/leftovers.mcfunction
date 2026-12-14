# Every second (core/leftovers) while Curse of the Blind is not active: whatever comes back looking like a structure
# void without being one (players who were offline, items taken out of a chest or from a chunk that wasn't loaded)
execute if data storage daisukes:state {active: ["blind"]} run return 0
execute as @a at @s run function daisukes:modifiers/blind/restore/player
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:item_model="minecraft:structure_void"] unless items entity @s contents minecraft:structure_void run function daisukes:modifiers/blind/restore/ground
execute as @e[type=#daisukes:blind/holders] at @s run function daisukes:modifiers/blind/restore/holder
kill @e[type=minecraft:item_display,tag=daisukes.cb_tmp]
