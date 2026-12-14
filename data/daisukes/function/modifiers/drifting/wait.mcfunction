# As the player: the next one, between #min and #max seconds from now (to the tick, at random)
execute store result score @s daisukes.drifting run random value 0..999999
scoreboard players operation @s daisukes.drifting %= #span daisukes.drifting
scoreboard players operation @s daisukes.drifting += #min_t daisukes.drifting
