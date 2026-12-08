tag @s remove daisukes.anchor_m
# If they stored it in a container, it's the one in front of them (the head can't turn with an inventory open): it stops
# glowing there
scoreboard players set #step daisukes.anchor 0
execute anchored eyes positioned ^ ^ ^ run function daisukes:modifiers/anchor/lost_step
function daisukes:modifiers/anchor/mark
