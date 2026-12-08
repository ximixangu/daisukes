execute if score #wait daisukes.anchor matches 1.. run return run scoreboard players remove #wait daisukes.anchor 1
# Anchor time: a random player on the ground (if possible, not the same as last time). If everyone is jumping, flying
# or swimming right now, try again next tick
execute as @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator,tag=!daisukes.anchor_last,predicate=daisukes:anchor/grounded,sort=random,limit=1] at @s run return run function daisukes:modifiers/anchor/drop
execute as @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator,predicate=daisukes:anchor/grounded,sort=random,limit=1] at @s run function daisukes:modifiers/anchor/drop
