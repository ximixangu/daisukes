# The creakings crumble and the scoreboards go
execute as @e[type=minecraft:creaking,tag=daisukes.heart_creaking] at @s run function daisukes:modifiers/dont_blink/crumble
kill @e[type=minecraft:interaction,tag=daisukes.heart_hit]
tag @a remove daisukes.heart_bound
scoreboard objectives remove daisukes.heart
scoreboard objectives remove daisukes.heart_t
scoreboard objectives remove daisukes.heart_l
scoreboard objectives remove daisukes.heart_s
data remove storage daisukes:heart s
