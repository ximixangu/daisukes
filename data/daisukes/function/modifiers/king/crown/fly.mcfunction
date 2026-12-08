# As a flying crown (every tick): toward the heir's head (monster) or, with king_to_wearer, the King's killer's
tag @e[tag=daisukes.king_dest] remove daisukes.king_dest
scoreboard players add @s daisukes.king_t 1
scoreboard players operation #cid daisukes.king_id = @s daisukes.king_id
execute if entity @s[tag=daisukes.king_to_wearer] as @e[type=minecraft:player,tag=daisukes.king_wearer,gamemode=!spectator] if score @s daisukes.king_id = #cid daisukes.king_id run tag @s add daisukes.king_dest
execute if entity @s[tag=!daisukes.king_to_wearer] as @e[tag=daisukes.king_heir] if score @s daisukes.king_id = #cid daisukes.king_id run tag @s add daisukes.king_dest

# Its destination is gone (died, left...): floats where it is
execute unless entity @e[tag=daisukes.king_dest] run return run function daisukes:modifiers/king/crown/lost

# Arrived (or flying for 4 s without catching up): lands. To a monster it goes to the eyes; to a player, 2 blocks above
# the eyes, where it'll be worn (at the eyes it would cross their screen)
execute if entity @s[tag=!daisukes.king_to_wearer] at @e[tag=daisukes.king_dest,limit=1] anchored eyes positioned ^ ^ ^ if entity @s[distance=..1.2] run return run function daisukes:modifiers/king/crown/land
execute if entity @s[tag=daisukes.king_to_wearer] at @e[tag=daisukes.king_dest,limit=1] anchored eyes positioned ^ ^ ^ positioned ~ ~2 ~ if entity @s[distance=..1.2] run return run function daisukes:modifiers/king/crown/land
execute if score @s daisukes.king_t matches 80.. run return run function daisukes:modifiers/king/crown/land

# Otherwise it moves 0.8 blocks that way leaving a golden trail (particles where it was). To aim 2 blocks above the
# player's eyes, it looks at their eyes from 2 blocks lower and goes back up
execute if entity @s[tag=!daisukes.king_to_wearer] facing entity @e[tag=daisukes.king_dest,limit=1] eyes run tp @s ^ ^ ^0.8
execute if entity @s[tag=daisukes.king_to_wearer] positioned ~ ~-2 ~ facing entity @e[tag=daisukes.king_dest,limit=1] eyes positioned ~ ~2 ~ run tp @s ^ ^ ^0.8
particle minecraft:dust{color: [1.0, 0.82, 0.25], scale: 1.0} ~ ~0.3 ~ 0.05 0.05 0.05 0 2
particle minecraft:wax_on ~ ~0.3 ~ 0.1 0.1 0.1 0 1
tag @e[tag=daisukes.king_dest] remove daisukes.king_dest
