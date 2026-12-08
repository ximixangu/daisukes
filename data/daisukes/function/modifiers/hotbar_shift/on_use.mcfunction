advancement revoke @s only daisukes:hotbar_shift/use
execute unless predicate daisukes:hotbar_shift/active run return 0
# Opened a chest, talked to a villager, put something in a frame...: the inventory goes back to the real one
function daisukes:modifiers/hotbar_shift/recover
execute at @s as @e[type=#daisukes:hotbar_shift/holders,distance=..8] run function daisukes:modifiers/hotbar_shift/fix_entity
# And it stays that way until they move their view again (they can't with a screen open)
function daisukes:modifiers/hotbar_shift/rot
scoreboard players operation @s daisukes.shift_rot = #rot daisukes.shift
