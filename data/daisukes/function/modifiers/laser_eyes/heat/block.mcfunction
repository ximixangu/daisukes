# As a player looking at a wall, at the point right in front of the surface. The fire would go into this point's block.
# If that's inside them (facing the wall they're against or the floor they stand on), nothing heats
scoreboard players set #kind daisukes.le 1
execute align xyz if entity @s[dx=0,dy=0,dz=0] run return run function daisukes:modifiers/laser_eyes/heat/none
# The same block as before? Its mark is there. Otherwise the mark moves there and starts from zero
scoreboard players set #same daisukes.le 0
execute if score #tgt daisukes.le matches 0 align xyz positioned ~0.5 ~0.5 ~0.5 as @e[type=minecraft:marker,tag=daisukes.le_spot,distance=..0.1] if score @s daisukes.le_id = #me daisukes.le run scoreboard players set #same daisukes.le 1
execute if score #same daisukes.le matches 0 align xyz positioned ~0.5 ~0.5 ~0.5 run function daisukes:modifiers/laser_eyes/heat/spot
scoreboard players add #heat daisukes.le 1
function daisukes:modifiers/laser_eyes/heat/fx
execute if score #heat daisukes.le >= #ignite daisukes.le align xyz positioned ~0.5 ~0.5 ~0.5 run function daisukes:modifiers/laser_eyes/fire/place
