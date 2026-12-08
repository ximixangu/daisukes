# The thread and the sweep of orphaned echoes run every 2 ticks, when #clock is 0
scoreboard players add #clock daisukes.ek 1
execute if score #clock daisukes.ek matches 2.. run scoreboard players set #clock daisukes.ek 0

# Newborn echoes: once invisible they grow (see echo/make)
execute as @e[type=minecraft:mannequin,tag=daisukes.ek_new] run function daisukes:modifiers/ekko/echo/grow

execute as @e[type=minecraft:player] at @s run function daisukes:modifiers/ekko/player
execute if score #clock daisukes.ek matches 0 run function daisukes:modifiers/ekko/sweep
