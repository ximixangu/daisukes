# Out of water you heat up and in it you cool down (player). Whoever dies starts cold again
execute as @a[scores={daisukes.heat_d=1..}] run function daisukes:modifiers/overheat/died

# Spectators have no bar (it comes back if they play again)
execute as @a[gamemode=spectator,scores={daisukes.heat_id=1..}] unless score @s daisukes.heat_v matches 0 run function daisukes:modifiers/overheat/hide

execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/overheat/player
