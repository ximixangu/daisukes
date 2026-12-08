# As the player's creaking (from the player's position): too far (or in another dimension) or duplicated, removed
execute unless entity @s[distance=..40] at @s run return run function daisukes:modifiers/heartbound/vanish
scoreboard players add #near daisukes.heart 1
execute if score #near daisukes.heart matches 2.. at @s run return run function daisukes:modifiers/heartbound/vanish
# Over 20 blocks for 3 s in a row (it can't follow you, or you run without looking at it): it comes out behind you again
execute if entity @s[distance=..20] run return run scoreboard players set @s daisukes.heart_t 0
scoreboard players add @s daisukes.heart_t 1
execute if score @s daisukes.heart_t matches 3.. at @s run function daisukes:modifiers/heartbound/lost
