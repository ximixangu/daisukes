# Reward of the syndrome/eat_food advancement: as the player who just ate, at their feet
advancement revoke @s only daisukes:syndrome/eat_food
execute if data storage daisukes:state {active: ["syndrome"]} at @s run function daisukes:util/teleport/chorus
