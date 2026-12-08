# Puts the inventory back to normal right now (screens, creative, end of the modifier, rescue...)
execute store result storage daisukes:shift args.u int 1 run data get entity @s UUID[0]
execute at @s run function daisukes:modifiers/hotbar_shift/buffer
execute at @s run function daisukes:modifiers/hotbar_shift/undo with storage daisukes:shift args
kill @e[type=item_display,tag=daisukes.shift_buf]
# Next time the illusion has to be redone
scoreboard players reset @s daisukes.shift
