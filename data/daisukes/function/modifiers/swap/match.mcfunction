# As a player who isn't in a pair yet, at them: a new number for the pair, and the partner. Another player who isn't
# in one either, at random (in this dimension with #same_dim); if none are left, a mob nearby (mob)
execute unless entity @s[tag=daisukes.swap_free] run return 0
tag @s remove daisukes.swap_free
scoreboard players add #pair daisukes.swap 1
scoreboard players operation @s daisukes.swap_pair = #pair daisukes.swap
execute if score #same_dim daisukes.swap matches 0 as @e[type=minecraft:player,tag=daisukes.swap_free,sort=random,limit=1] run return run function daisukes:modifiers/swap/join
execute if score #same_dim daisukes.swap matches 1 as @e[type=minecraft:player,tag=daisukes.swap_free,distance=0..,sort=random,limit=1] run return run function daisukes:modifiers/swap/join
function daisukes:modifiers/swap/mob with storage daisukes:swap arg
