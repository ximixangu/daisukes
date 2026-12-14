execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/slimey/player
# This tick's falls have been checked (those of players not checked, like the dead, don't count either)
scoreboard players reset * daisukes.slimey_cm

# New mobs (just spawned or loaded) start oozing at once (ooze). Every second, all of them again (second)
execute as @e[type=!#daisukes:slimey/no_ooze,tag=!daisukes.slimey_ooze] run function daisukes:modifiers/slimey/ooze
scoreboard players add #sec daisukes.slimey 1
execute if score #sec daisukes.slimey matches 20.. run function daisukes:modifiers/slimey/second
