# As the player who placed the block: where it is (unless two got mixed up) and, from the feet marker, go find it
scoreboard players operation #me daisukes.earth = @s daisukes.earth
data remove storage daisukes:earth w
execute unless entity @s[tag=daisukes.earth_many] run function daisukes:modifiers/living_earth/where
advancement revoke @s only daisukes:living_earth/where
tag @s remove daisukes.earth_placing
tag @s remove daisukes.earth_many
execute as @e[type=minecraft:marker,tag=daisukes.earth_pend] if score @s daisukes.earth = #me daisukes.earth at @s run function daisukes:modifiers/living_earth/pend
