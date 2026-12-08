# As a shadow: a shockwave and colored notes
particle minecraft:sonic_boom ~ ~1 ~ 0 0 0 0 1 force
particle minecraft:note ~ ~1 ~ 1 0.5 1 1 12 force
playsound minecraft:entity.breeze.wind_burst hostile @a ~ ~ ~ 1 1.2

# Anyone within 1.5 blocks takes 1.5 hearts on normal difficulty (goes through armor and shields) and is pushed away
execute as @e[type=player,gamemode=!spectator,distance=..1.5] run damage @s 3 minecraft:sonic_boom at ~ ~ ~

tag @s remove daisukes.shadow_armed
