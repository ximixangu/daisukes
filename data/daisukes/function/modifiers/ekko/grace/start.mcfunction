# As a player who just returned: no fall damage until they land (and at least 1 s), in case the tp doesn't clear the
# fall they had (returning to the echo mid-fall would still hit them)
attribute @s minecraft:fall_damage_multiplier modifier remove daisukes:ekko
attribute @s minecraft:fall_damage_multiplier modifier add daisukes:ekko -1 add_multiplied_total
tag @s add daisukes.ek_fall
scoreboard players set @s daisukes.ek_gr 20
