# As the player who placed the block: where it is (unless two got mixed up) and, from the feet marker, go find it
scoreboard players operation #me daisukes.falling = @s daisukes.falling
data remove storage daisukes:falling w
execute unless entity @s[tag=daisukes.falling_many] run function daisukes:modifiers/falling_blocks/where
advancement revoke @s only daisukes:falling_blocks/where
tag @s remove daisukes.falling_placing
tag @s remove daisukes.falling_many
execute as @e[type=minecraft:marker,tag=daisukes.falling_look] if score @s daisukes.falling = #me daisukes.falling at @s run function daisukes:modifiers/falling_blocks/look
