# One step of the beam (as a player, at the point). If the block isn't one it passes through (air, water, plants,
# torches...), it hits a wall. If a mob or a player is within half a block, it hits them. Otherwise it goes on
scoreboard players add #dist daisukes.le 8
execute unless predicate daisukes:laser_eyes/open run return run function daisukes:modifiers/laser_eyes/ray/wall
execute positioned ~-0.5 ~-0.5 ~-0.5 if entity @e[type=!#daisukes:non_mob,tag=!daisukes.le_me,tag=!daisukes.le_ghost,dx=0,dy=0,dz=0] positioned ~0.5 ~0.5 ~0.5 run return run function daisukes:modifiers/laser_eyes/ray/mob
execute if score #specks daisukes.le matches 1 if score #dist daisukes.le matches ..384 run function daisukes:modifiers/laser_eyes/ray/speck
execute if score #dist daisukes.le < #reach daisukes.le positioned ^ ^ ^1 run function daisukes:modifiers/laser_eyes/ray/step
