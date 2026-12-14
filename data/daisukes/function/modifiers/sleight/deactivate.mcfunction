# End of the illusion: everyone gets their real inventory back
execute as @a[scores={daisukes.shift_dead=1..}] run function daisukes:modifiers/sleight/died
execute as @a run function daisukes:modifiers/sleight/recover
# No longer active: the advancements stop listening
scoreboard players reset #on daisukes.shift
advancement grant @a only daisukes:sleight/changed
advancement grant @a only daisukes:sleight/rescue

# Leftovers around the loaded world: items on the ground, frames, mounts, arrows...
execute as @e[type=item] if items entity @s contents *[custom_data~{daisukes_shift:{}}] run function daisukes:modifiers/sleight/drop
execute as @e[type=item] if items entity @s contents *[bundle_contents] run function daisukes:modifiers/sleight/drop_bag
execute as @e[type=#daisukes:sleight/holders] run function daisukes:modifiers/sleight/fix_entity
execute as @e[type=#daisukes:sleight/projectiles] if data entity @s item.components."minecraft:custom_data".daisukes_shift run function daisukes:modifiers/sleight/fix_nbt {src:"entity @s",path:"item"}

kill @e[type=item_display,tag=daisukes.shift_fx]
kill @e[type=item_display,tag=daisukes.shift_buf]
bossbar remove daisukes:shift
scoreboard objectives remove daisukes.shift
scoreboard objectives remove daisukes.shift_uid
scoreboard objectives remove daisukes.shift_rot
scoreboard objectives remove daisukes.shift_dirty
scoreboard objectives remove daisukes.shift_dead
