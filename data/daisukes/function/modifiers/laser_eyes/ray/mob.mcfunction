# Hits a mob or a player: the beam ends a quarter block further (inside them) and heats them (the nearest, if several)
scoreboard players set #kind daisukes.le 2
scoreboard players add #dist daisukes.le 2
execute positioned ~-0.5 ~-0.5 ~-0.5 as @e[type=!#daisukes:non_mob,tag=!daisukes.le_me,tag=!daisukes.le_ghost,dx=0,dy=0,dz=0,sort=nearest,limit=1] positioned ~0.5 ~0.5 ~0.5 run function daisukes:modifiers/laser_eyes/heat/mob
