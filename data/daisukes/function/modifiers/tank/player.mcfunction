# As a (non-spectator) player, at their feet, every tick

# Jump: all their mines explode (mine/detonate). Counts the jump the server sees (jumped) and also the jump key pressed
# from the ground, even if they can't jump (another modifier). Riding, jumping belongs to the vehicle
execute if score @s daisukes.tk_jump matches 1.. run function daisukes:modifiers/tank/jumped
execute if predicate daisukes:tank/jump if entity @s[tag=daisukes.tk_ground,tag=!daisukes.tk_hop] unless predicate daisukes:tank/riding run function daisukes:modifiers/tank/mine/detonate
tag @s remove daisukes.tk_hop
execute if predicate daisukes:tank/jump run tag @s add daisukes.tk_hop
tag @s remove daisukes.tk_ground
execute if predicate daisukes:on_ground run tag @s add daisukes.tk_ground

# Shift pressed now (not the tick before): plants a mine (mine/plant checks they're on the ground and not riding)
execute if predicate daisukes:tank/sneak unless entity @s[tag=daisukes.tk_sneak] run function daisukes:modifiers/tank/mine/plant
tag @s remove daisukes.tk_sneak
execute if predicate daisukes:tank/sneak run tag @s add daisukes.tk_sneak

# Riding (horse, boat...): the vehicle's controls. A or D, only one of them: turns (turn). Otherwise moves as usual
# (free)
execute if predicate daisukes:tank/riding run return run function daisukes:modifiers/tank/free
execute if predicate daisukes:tank/left run return run function daisukes:modifiers/tank/turn with storage daisukes:tank config.left
execute if predicate daisukes:tank/right run return run function daisukes:modifiers/tank/turn with storage daisukes:tank config.right
function daisukes:modifiers/tank/free
