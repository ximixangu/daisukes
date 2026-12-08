# Com al jugador: el proxim cop, d'aqui a entre #min i #max segons (al tick, a l'atzar)
execute store result score @s daisukes.drifting run random value 0..999999
scoreboard players operation @s daisukes.drifting %= #span daisukes.drifting
scoreboard players operation @s daisukes.drifting += #min_t daisukes.drifting
