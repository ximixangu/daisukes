# Reward of the fire_shield/damage_block advancement: as the player who blocked, at their feet
advancement revoke @s only daisukes:fire_shield/damage_block
execute if data storage daisukes:state {active: ["fire_shield"]} at @s run function daisukes:modifiers/fire_shield/trigger_fire
