# #warn seconds before the swap: new pairs (nobody has a number left from the last round: go clears them all). Players
# still playing (not in creative or spectator) go in random order (match)
scoreboard players set #pair daisukes.swap 0
tag @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator] add daisukes.swap_free
execute as @e[type=minecraft:player,tag=daisukes.swap_free,sort=random] at @s run function daisukes:modifiers/swap/match

# The warning: each player with a partner sees who it is, and the partner glows
execute if score #warn daisukes.swap matches 1.. as @e[type=minecraft:player,scores={daisukes.swap_pair=1..}] at @s run function daisukes:modifiers/swap/warn with storage daisukes:swap arg
