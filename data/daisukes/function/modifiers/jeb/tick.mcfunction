# Whoever died and already respawned adopts again (if no jeb_ is nearby)
execute as @e[type=minecraft:player,scores={daisukes.jeb_deaths=1..}] run function daisukes:modifiers/jeb/respawn

# Every living player has their jeb_ (late joiners too)
execute as @e[type=minecraft:player,gamemode=!spectator] unless score @s daisukes.jeb matches 0.. at @s run function daisukes:modifiers/jeb/adopt

# Away from every jeb_ (more than 8 blocks) for 1 s: TNT at the feet, and every second they stay away
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/jeb/check
