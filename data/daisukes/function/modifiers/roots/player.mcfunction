# As each player who can play (alive, in survival or adventure)
execute unless score @s daisukes.roots matches 1.. run function daisukes:modifiers/roots/join
scoreboard players operation #me daisukes.roots = @s daisukes.roots
# Not seen for more than a tick (died, was in creative or spectator, had disconnected): free, and what they walked
# meanwhile doesn't count
scoreboard players operation #gap daisukes.roots = #time daisukes.roots
scoreboard players operation #gap daisukes.roots -= @s daisukes.roots_z
scoreboard players operation @s daisukes.roots_z = #time daisukes.roots
execute if score #gap daisukes.roots matches 2.. run function daisukes:modifiers/roots/back
function daisukes:modifiers/roots/moving
execute if score @s daisukes.roots_p matches 0 run return 0
scoreboard players add #busy daisukes.roots 1
# Their pieces
tag @s add daisukes.roots_me
execute as @e[tag=daisukes.roots,type=!minecraft:player] if score @s daisukes.roots = #me daisukes.roots run tag @s add daisukes.roots_mine
# (in reverse, so something new shows a tick before it animates)
execute if score @s daisukes.roots_p matches 2 run function daisukes:modifiers/roots/hold
execute if score @s daisukes.roots_p matches 1 run function daisukes:modifiers/roots/grab
tag @e[tag=daisukes.roots_mine] remove daisukes.roots_mine
tag @s remove daisukes.roots_me
