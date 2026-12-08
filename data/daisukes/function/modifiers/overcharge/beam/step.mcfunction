# One step of the beam (half a block), facing the pointer. Returns #res: 1 arrived, 2 too long (#max steps), 3 a block
# in the way. #mode: 0 test only, 1 charging, 2 active, 3 drawing only (arc to a lightning rod)
scoreboard players add #steps daisukes.oc 1
execute if score #steps daisukes.oc > #max daisukes.oc run return run scoreboard players set #res daisukes.oc 2
execute if entity @e[type=minecraft:marker,tag=daisukes.oc_pointer,distance=..0.5] run return run scoreboard players set #res daisukes.oc 1
execute unless block ~ ~ ~ #daisukes:overcharge/clear run return run scoreboard players set #res daisukes.oc 3
# Players touching it (a 1-block cube around the point). Not in the first block at each end: mobs must be hittable up
# close
execute if score #mode daisukes.oc matches 1..2 if score #steps daisukes.oc matches 3.. unless entity @e[type=minecraft:marker,tag=daisukes.oc_pointer,distance=..1] positioned ~-0.5 ~-0.5 ~-0.5 if entity @e[type=minecraft:player,dx=0,dy=0,dz=0,gamemode=!spectator,gamemode=!creative] positioned ~0.5 ~0.5 ~0.5 run function daisukes:modifiers/overcharge/beam/touch
execute if score #mode daisukes.oc matches 1 run particle minecraft:electric_spark ~ ~ ~ 0.08 0.08 0.08 0 1 force
execute if score #mode daisukes.oc matches 2 run function daisukes:modifiers/overcharge/beam/draw
execute if score #mode daisukes.oc matches 3 run particle minecraft:electric_spark ~ ~ ~ 0.1 0.1 0.1 0.02 3 force
execute positioned ^ ^ ^0.5 run function daisukes:modifiers/overcharge/beam/step
