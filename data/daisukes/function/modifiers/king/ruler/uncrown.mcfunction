# As a monster that stops being King without dying (the crown fades, the modifier ends...)
tag @s remove daisukes.king
scoreboard players reset @s daisukes.king_id
attribute @s minecraft:max_health modifier remove daisukes:king
execute if entity @s[team=daisukes.king] run team leave @s
effect clear @s minecraft:glowing
