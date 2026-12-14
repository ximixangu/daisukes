# Reward of the syndrome/player_hurt advancement: as the player who took damage, at their feet
advancement revoke @s only daisukes:syndrome/player_hurt
execute if data storage daisukes:state {active: ["syndrome"]} at @s run function daisukes:util/teleport/chorus
