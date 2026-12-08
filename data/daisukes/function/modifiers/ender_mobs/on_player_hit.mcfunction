# Reward of the ender_mobs/player_hit advancement: as the player who just hurt a mob, at the very moment of the hit.
# Marks the mob (hit/mine) so it jumps next tick (hits): right now, mid-hit, knockback and sweep still have to reach
# it. Within 64 blocks at most (far arrows)
advancement revoke @s only daisukes:ender_mobs/player_hit
execute unless data storage daisukes:state {active: ["ender_mobs"]} run return 0
tag @s add daisukes.em_me
execute as @e[distance=..64,type=!minecraft:player,type=!#daisukes:non_mob,type=!#daisukes:ender_mobs/never,tag=!daisukes.em_hit] if function daisukes:modifiers/ender_mobs/hit/mine run function daisukes:modifiers/ender_mobs/hit/mark
tag @s remove daisukes.em_me
