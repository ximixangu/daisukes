# Reward of the slippery/player_hurt advancement: as the player who took damage (not if the shield stopped all of it),
# at their feet. Not if the hit killed them: the inventory already dropped (or stays, with keepInventory)
advancement revoke @s only daisukes:slippery/player_hurt
execute if data storage daisukes:state {active: ["slippery"]} if entity @s[gamemode=!spectator] unless data entity @s {Health: 0.0f} run function daisukes:modifiers/slippery/scatter
