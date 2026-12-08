# As the soul, chasing the player tagged soul_me
tag @s add daisukes.soul_seen
scoreboard players add @s daisukes.soul 1
execute if entity @s[tag=daisukes.soul_hunt] run function daisukes:modifiers/soul_escape/soul/hunt
execute if entity @s[tag=daisukes.soul_strike] run function daisukes:modifiers/soul_escape/soul/strike
# While diving, if it touches a player (theirs or anyone), it explodes
execute if entity @s[tag=daisukes.soul_strike] if score @s daisukes.soul matches 12.. at @s positioned ~ ~-0.55 ~ if entity @e[type=minecraft:player,gamemode=!spectator,distance=..1.3] at @s run function daisukes:modifiers/soul_escape/soul/burst
