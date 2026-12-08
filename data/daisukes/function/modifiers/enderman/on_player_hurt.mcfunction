# Reward of the enderman/player_hurt advancement: as the player who took damage, at their feet
advancement revoke @s only daisukes:enderman/player_hurt
execute if data storage daisukes:state {active: ["enderman"]} at @s run function daisukes:util/teleport/chorus
