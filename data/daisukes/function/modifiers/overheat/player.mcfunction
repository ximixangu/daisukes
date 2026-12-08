# As a living player, at their feet. Every tick

# No bar yet (just activated, or joined late): theirs, empty
execute unless score @s daisukes.heat_id matches 1.. run function daisukes:modifiers/overheat/join
execute store result storage daisukes:heat tmp.id int 1 run scoreboard players get @s daisukes.heat_id

# Touching water? In water (waterlogged blocks too) or inside a cauldron with water (the only kind in the Nether)
scoreboard players set #wet daisukes.heat 0
execute if predicate daisukes:overheat/wet run scoreboard players set #wet daisukes.heat 1
execute if score #wet daisukes.heat matches 1 run function daisukes:modifiers/overheat/wet
execute if score #wet daisukes.heat matches 0 run function daisukes:modifiers/overheat/dry

# Bar: the value every tick; color and text only when they change
#   1 cool (white) | 2 warm, from half (yellow) | 3 very hot, from 80 % (red) | 4 burning | 5 cooling (blue)
scoreboard players set #want daisukes.heat 1
execute if score @s daisukes.heat >= #warm daisukes.heat run scoreboard players set #want daisukes.heat 2
execute if score @s daisukes.heat >= #hot daisukes.heat run scoreboard players set #want daisukes.heat 3
execute if score #wet daisukes.heat matches 1 if score @s daisukes.heat matches 1.. run scoreboard players set #want daisukes.heat 5
execute if score @s daisukes.heat_b matches 1.. run scoreboard players set #want daisukes.heat 4
execute unless score @s daisukes.heat_v = #want daisukes.heat run function daisukes:modifiers/overheat/bar/set with storage daisukes:heat tmp
function daisukes:modifiers/overheat/bar/value with storage daisukes:heat tmp
