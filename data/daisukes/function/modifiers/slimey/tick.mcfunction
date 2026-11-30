execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/slimey/player
# Les caigudes d'aquest tick ja s'han mirat (les de qui no s'ha mirat, com els morts, tampoc compten)
scoreboard players reset * daisukes.slimey_cm
