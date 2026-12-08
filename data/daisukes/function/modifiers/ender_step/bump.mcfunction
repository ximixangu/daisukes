# As a player: can't go this way (they'd fall from too high). Only they notice
scoreboard players operation @s daisukes.ender_step = #bump daisukes.ender_step
playsound minecraft:entity.shulker.hurt_closed player @s ~ ~ ~ 0.3 1.5
particle minecraft:reverse_portal ~ ~0.1 ~ 0.2 0 0.2 0 4 normal @s
