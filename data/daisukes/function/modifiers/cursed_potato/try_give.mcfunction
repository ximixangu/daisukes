# A random inventory slot (0-8 hotbar, 9-35 the rest). If something is already there, no potato this time
scoreboard players set @s daisukes.potato 0
execute store result storage daisukes:temp potato.slot int 1 run random value 0..35
function daisukes:modifiers/cursed_potato/give with storage daisukes:temp potato
