# As the player: not locked up anymore
execute if entity @s[tag=daisukes.cw_frozen] run effect clear @s minecraft:glowing
tag @s remove daisukes.cw_frozen
