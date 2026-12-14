# Each new player gets a number (and from now on can fire the "block placed with nothing below" advancement)
execute as @a unless score @s daisukes.falling matches 1.. run function daisukes:modifiers/falling_blocks/join
# Placed blocks not searched yet (the used advancement didn't fire): now. Any marker left means the player is gone
execute as @a[tag=daisukes.falling_placing] run function daisukes:modifiers/falling_blocks/finish
kill @e[type=minecraft:marker,tag=daisukes.falling_look]
