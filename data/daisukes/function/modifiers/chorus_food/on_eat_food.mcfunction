# Reward of the chorus_food/eat_food advancement: as the player who just ate, at their feet
advancement revoke @s only daisukes:chorus_food/eat_food
execute if data storage daisukes:state {active: ["chorus_food"]} at @s run function daisukes:util/teleport/chorus
