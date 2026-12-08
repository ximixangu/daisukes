# Reward of the balloon/player_hurt advancement: as the player who took damage, at their feet
advancement revoke @s only daisukes:balloon/player_hurt
execute if data storage daisukes:state {active: ["balloon"]} run function daisukes:modifiers/balloon/float
