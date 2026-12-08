# As a player who killed mobs since the previous tick (mob_kills stat, crushed ones too): #kill mass each
scoreboard players operation #n daisukes.km = @s daisukes.km_kills
scoreboard players operation #n daisukes.km *= #kill daisukes.km
scoreboard players operation @s daisukes.km_mass += #n daisukes.km
scoreboard players reset @s daisukes.km_kills
