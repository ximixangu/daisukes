scoreboard players set #sec daisukes.heart 0
# Creakings of someone who's gone or not bound (dead, disconnected, in creative...) or from before: removed (and
# hitboxes left without a creaking)
execute as @e[type=minecraft:creaking,tag=daisukes.heart_creaking] at @s run function daisukes:modifiers/dont_blink/owner
execute as @e[type=minecraft:interaction,tag=daisukes.heart_hit] run function daisukes:modifiers/dont_blink/box_owner
