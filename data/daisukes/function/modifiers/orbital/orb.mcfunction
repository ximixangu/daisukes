# As the orb (the hitbox), from its owner's eyes
scoreboard players add @s daisukes.orb_age 1
# Hit (left or right click, by any player)
execute if data entity @s attack run function daisukes:modifiers/orbital/hit
execute if data entity @s interaction run function daisukes:modifiers/orbital/hit
execute if entity @s[tag=daisukes.orb_dead] run return run kill @s
# The fuse ran out: it explodes
execute if score @s daisukes.orb_age >= @s daisukes.orb_life run return run function daisukes:modifiers/orbital/boom
function daisukes:modifiers/orbital/fuse
function daisukes:modifiers/orbital/move
