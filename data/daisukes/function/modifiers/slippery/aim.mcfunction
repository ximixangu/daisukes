# As a new marker, at the player's feet and with their rotation (killed at the end).
# The marker used to be created at 0 0 0 of the world: if that chunk wasn't loaded it couldn't be found and some were
# left behind. Now it's measured relative to the feet: (where it ends up) - (where it was) = velocity
execute store result score #x0 daisukes.math run data get entity @s Pos[0] 1000
execute store result score #y0 daisukes.math run data get entity @s Pos[1] 1000
execute store result score #z0 daisukes.math run data get entity @s Pos[2] 1000
tp @s ^ ^0.1 ^0.35
execute store result score #x1 daisukes.math run data get entity @s Pos[0] 1000
execute store result score #y1 daisukes.math run data get entity @s Pos[1] 1000
execute store result score #z1 daisukes.math run data get entity @s Pos[2] 1000
scoreboard players operation #x1 daisukes.math -= #x0 daisukes.math
scoreboard players operation #y1 daisukes.math -= #y0 daisukes.math
scoreboard players operation #z1 daisukes.math -= #z0 daisukes.math

execute store result entity @n[type=minecraft:item,tag=daisukes.slip] Motion[0] double 0.001 run scoreboard players get #x1 daisukes.math
execute store result entity @n[type=minecraft:item,tag=daisukes.slip] Motion[1] double 0.001 run scoreboard players get #y1 daisukes.math
execute store result entity @n[type=minecraft:item,tag=daisukes.slip] Motion[2] double 0.001 run scoreboard players get #z1 daisukes.math
kill @s
