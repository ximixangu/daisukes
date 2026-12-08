# As a monster that just got the crown: it's the King now. Glows gold (the team) and has 5 more hearts, at full health.
# The court bar shows its name and health
tag @s remove daisukes.king_heir
tag @s add daisukes.king
team join daisukes.king @s
# If it belonged to another King's court, it's not invincible anymore (the King never is)
execute if score @s daisukes.king_sub matches 1.. run effect clear @s minecraft:resistance
scoreboard players reset @s daisukes.king_sub
attribute @s minecraft:max_health modifier add daisukes:king 10 add_value
data merge entity @s {Health: 1024f}
effect give @s minecraft:glowing 2 0 true
function daisukes:modifiers/king/bar/reign with storage daisukes:king arg
