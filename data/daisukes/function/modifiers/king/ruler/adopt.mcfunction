# As a monster wearing the crown without being this court's King (#cid): the King converted (drowned, zombified
# piglin, stray...) and the new monster kept the crown. It stays King (without healing)
scoreboard players operation @s daisukes.king_id = #cid daisukes.king_id
tag @s add daisukes.king
team join daisukes.king @s
execute if score @s daisukes.king_sub matches 1.. run effect clear @s minecraft:resistance
scoreboard players reset @s daisukes.king_sub
attribute @s minecraft:max_health modifier add daisukes:king 10 add_value
effect give @s minecraft:glowing 2 0 true
execute store result storage daisukes:king arg.id int 1 run scoreboard players get @s daisukes.king_id
function daisukes:modifiers/king/bar/reign with storage daisukes:king arg
