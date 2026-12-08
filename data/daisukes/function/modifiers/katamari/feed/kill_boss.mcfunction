# Reward of the katamari/kill_boss advancement: as the player who just killed a boss (tag daisukes:katamari/boss), on
# top of the usual #kill. It revokes itself; if Katamari is not active, nothing else
advancement revoke @s only daisukes:katamari/kill_boss
execute if data storage daisukes:state {active: ["katamari"]} run scoreboard players operation @s daisukes.km_mass += #kill_boss daisukes.km
