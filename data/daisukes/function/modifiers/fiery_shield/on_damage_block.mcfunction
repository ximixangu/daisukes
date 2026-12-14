# Reward of the fiery_shield/damage_block advancement: as the player who blocked, at their feet
advancement revoke @s only daisukes:fiery_shield/damage_block
execute if data storage daisukes:state {active: ["fiery_shield"]} at @s run function daisukes:modifiers/fiery_shield/trigger_fire
