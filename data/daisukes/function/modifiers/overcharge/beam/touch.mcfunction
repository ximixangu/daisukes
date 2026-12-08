# A player touches the beam at this point. If it's still charging, it won't activate while they're there; if active,
# it shocks them
execute if score #mode daisukes.oc matches 1 run return run scoreboard players set #hold daisukes.oc 1
execute positioned ~-0.5 ~-0.5 ~-0.5 as @e[type=minecraft:player,dx=0,dy=0,dz=0,gamemode=!spectator,gamemode=!creative,tag=!daisukes.oc_zapped] positioned ~0.5 ~0.5 ~0.5 run function daisukes:modifiers/overcharge/beam/zap
