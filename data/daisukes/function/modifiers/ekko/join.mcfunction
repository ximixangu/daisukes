# As the player the first time we see them: new number and nothing pending
execute store result score @s daisukes.ek_id run scoreboard players add #next daisukes.ek 1
scoreboard players set @s daisukes.ek_t 0
scoreboard players set @s daisukes.ek_cd 0
scoreboard players set @s daisukes.ek_hp 0
scoreboard players set @s daisukes.ek_dead 0
scoreboard players set @s daisukes.ek_left 0
# Leftovers from another time (they left right as they returned to an echo, and leftovers didn't see them)
execute if entity @s[tag=daisukes.ek_cap] run function daisukes:modifiers/ekko/health/release
execute if entity @s[tag=daisukes.ek_fall] run function daisukes:modifiers/ekko/grace/end
# If Shift was already held when it started, it doesn't count until released and pressed again
tag @s remove daisukes.ek_held
execute if predicate daisukes:ekko/sneak run tag @s add daisukes.ek_held
