# One marker per player at the center of the block they look at. If they had one before (died, came back...), they mine
# normally again
execute if entity @s[tag=daisukes.earth_tough] run function daisukes:modifiers/living_earth/tough_off
summon minecraft:marker ~ ~ ~ {Tags: ["daisukes.earth", "daisukes.earth_cursor", "daisukes.earth_new"]}
scoreboard players operation @e[type=minecraft:marker,tag=daisukes.earth_new] daisukes.earth = #me daisukes.earth
scoreboard players set @e[type=minecraft:marker,tag=daisukes.earth_new] daisukes.earth_k 0
tag @e[type=minecraft:marker,tag=daisukes.earth_new] remove daisukes.earth_new
