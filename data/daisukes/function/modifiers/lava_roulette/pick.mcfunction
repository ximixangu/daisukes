# Picks a block around a random player (even mid-jump). If there's nothing around them that can come up (swimming,
# flying...), tries another. Leaves the block id in "new" (or nothing)
data remove storage daisukes:lava new
scoreboard players set #picking daisukes.lava 1
execute as @e[type=minecraft:player,gamemode=!spectator,gamemode=!creative,sort=random,limit=1] at @s run function daisukes:modifiers/lava_roulette/find
execute unless data storage daisukes:lava new as @e[type=minecraft:player,gamemode=!spectator,gamemode=!creative,sort=random,limit=1] at @s run function daisukes:modifiers/lava_roulette/find
scoreboard players set #picking daisukes.lava 0
