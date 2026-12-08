# Unlit charge. If nobody is within 32 blocks it disappears (new ones appear wherever you are)
execute unless entity @e[type=minecraft:player,distance=..32] run return run kill @s
scoreboard players add @s daisukes.bspot 1
execute if score @s daisukes.bspot matches ..20 run return 0

# Covered by a block (or water) or with no ground below: defused
execute unless block ~ ~ ~ #daisukes:blind_spot/cell run return run function daisukes:modifiers/blind_spot/defuse
execute if block ~ ~-1 ~ #minecraft:replaceable run return run function daisukes:modifiers/blind_spot/defuse

# A player or a living creature steps on it, or a projectile touches it: it lights
execute if entity @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator,distance=..0.7] run return run function daisukes:modifiers/blind_spot/light {fuse: 11}
execute if entity @e[type=!minecraft:player,type=!#daisukes:non_mob,distance=..0.7] run return run function daisukes:modifiers/blind_spot/light {fuse: 11}
execute if entity @e[type=#minecraft:impact_projectiles,distance=..1.8] run return run function daisukes:modifiers/blind_spot/light {fuse: 4}

# Revealed if someone sneaks within 5.5 blocks or walks within 1.5. Once marked, it shows for 10 s
scoreboard players operation #m daisukes.bspot = @s daisukes.bspot
scoreboard players operation #m daisukes.bspot %= #20 daisukes.bspot
execute if entity @e[type=minecraft:player,gamemode=!spectator,distance=..5.5,predicate=daisukes:blind_spot/sneaking] run function daisukes:modifiers/blind_spot/spot
execute if entity @e[type=minecraft:player,gamemode=!spectator,distance=..1.5] run function daisukes:modifiers/blind_spot/spot
execute if score @s daisukes.bspot_fx matches 1.. run function daisukes:modifiers/blind_spot/shown
