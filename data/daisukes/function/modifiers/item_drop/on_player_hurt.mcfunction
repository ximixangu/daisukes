# Reward of the item_drop/player_hurt advancement: as the player who took damage (not if the shield stopped all of it),
# at their feet. Not if the hit killed them: the inventory already dropped (or stays, with keepInventory)
advancement revoke @s only daisukes:item_drop/player_hurt
execute if data storage daisukes:state {active: ["item_drop"]} if entity @s[gamemode=!spectator] unless data entity @s {Health: 0.0f} run function daisukes:modifiers/item_drop/scatter
