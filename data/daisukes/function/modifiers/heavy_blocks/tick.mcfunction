# Each new player gets a number (and from now on can fire the "block placed with nothing below" advancement)
execute as @a unless score @s daisukes.heavy matches 1.. run function daisukes:modifiers/heavy_blocks/join
# Placed blocks not searched yet (the used advancement didn't fire): now. Any marker left means the player is gone
execute as @a[tag=daisukes.heavy_placing] run function daisukes:modifiers/heavy_blocks/finish
kill @e[type=minecraft:marker,tag=daisukes.heavy_look]
