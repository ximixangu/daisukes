scoreboard players add #now daisukes.weight 1
# @e (not @a) so dead players don't count
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/heavy/player
