# As a player the server saw jump (stat): only counts if the jump key is pressed now or the tick before, since a hit or
# an explosion lifting them off the ground also counts as a jump
scoreboard players set @s daisukes.tk_jump 0
execute if predicate daisukes:tank/jump run return run function daisukes:modifiers/tank/mine/detonate
execute if entity @s[tag=daisukes.tk_hop] run function daisukes:modifiers/tank/mine/detonate
