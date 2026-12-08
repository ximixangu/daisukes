execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/slimey/player
# This tick's falls have been checked (those of players not checked, like the dead, don't count either)
scoreboard players reset * daisukes.slimey_cm
