# Died: if the inventory dropped, the item kept aside drops where they died too
scoreboard players reset @s daisukes.shift_dead
execute store result storage daisukes:shift args.u int 1 run data get entity @s UUID[0]
function daisukes:modifiers/sleight/died_drop with storage daisukes:shift args
