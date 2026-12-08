# Reward of the katamari/kill_big advancement: as the player who just killed a big mob (tag daisukes:katamari/big), on
# top of the usual #kill. It revokes itself; if Katamari is not active, nothing else
advancement revoke @s only daisukes:katamari/kill_big
execute if data storage daisukes:state {active: ["katamari"]} run scoreboard players operation @s daisukes.km_mass += #kill_big daisukes.km
