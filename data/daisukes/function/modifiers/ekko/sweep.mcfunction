# Every 2 ticks, after the players: echoes nobody marked (their player died, left, is a spectator, or it's an old echo
# coming back with its chunk) fade
execute as @e[type=minecraft:mannequin,tag=daisukes.ek,tag=!daisukes.ek_ok] at @s run function daisukes:modifiers/ekko/echo/vanish
tag @e[type=minecraft:mannequin,tag=daisukes.ek_ok] remove daisukes.ek_ok
