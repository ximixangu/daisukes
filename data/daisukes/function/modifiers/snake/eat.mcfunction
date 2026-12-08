# Reward of the snake/eat advancement: as a player who just ate (anything with the food component), at their feet. It
# revokes itself each time; if Snake is not active, nothing else
advancement revoke @s only daisukes:snake/eat
execute if data storage daisukes:state {active: ["snake"]} run function daisukes:modifiers/snake/grow
