advancement revoke @s only daisukes:sleight/use
execute unless predicate daisukes:sleight/active run return 0
# Opened a chest, talked to a villager, put something in a frame...: the inventory goes back to the real one
function daisukes:modifiers/sleight/recover
execute at @s as @e[type=#daisukes:sleight/holders,distance=..8] run function daisukes:modifiers/sleight/fix_entity
# And it stays that way until they move their view again (they can't with a screen open)
function daisukes:modifiers/sleight/rot
scoreboard players operation @s daisukes.shift_rot = #rot daisukes.shift
