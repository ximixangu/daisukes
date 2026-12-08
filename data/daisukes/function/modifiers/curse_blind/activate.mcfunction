# Curse of the Blind. Every item gets the item_model component = structure_void: it looks like a structure void but is
# still the same item (name, use, durability...). When it ends, restore removes the component. It affects the
# inventory, armor, offhand, cursor, crafting grid and ground items near players (tick)
scoreboard objectives add daisukes.cb dummy

# =====================================================================
#  SETTINGS (read on activation: after changing them, /reload and activate it again)
# =====================================================================
# Ground items within this many blocks of each player become structure voids before they're picked up, so they stack
# with what you already have (0 = none: then everything you pick up makes a separate stack)
scoreboard players set #ground daisukes.cb 12
# =====================================================================

execute if score #ground daisukes.cb matches ..-1 run scoreboard players set #ground daisukes.cb 0
execute if score #ground daisukes.cb matches 33.. run scoreboard players set #ground daisukes.cb 32
execute store result storage daisukes:curse_blind config.r int 1 run scoreboard players get #ground daisukes.cb

scoreboard players set #clock daisukes.cb 0
kill @e[type=minecraft:item_display,tag=daisukes.cb_tmp]
execute as @a at @s run function daisukes:modifiers/curse_blind/intro
