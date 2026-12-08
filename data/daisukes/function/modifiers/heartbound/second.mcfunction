scoreboard players set #sec daisukes.heart 0
# Creakings of someone who's gone or not bound (dead, disconnected, in creative...) or from before: removed (and
# hitboxes left without a creaking)
execute as @e[type=minecraft:creaking,tag=daisukes.heart_creaking] at @s run function daisukes:modifiers/heartbound/owner
execute as @e[type=minecraft:interaction,tag=daisukes.heart_hit] run function daisukes:modifiers/heartbound/box_owner
# Hearts from the old version (in chunks that weren't loaded at cleanup): back to the block they were
execute as @e[type=minecraft:interaction,tag=daisukes.heart_core] at @s positioned ~ ~0.505 ~ run function daisukes:modifiers/heartbound/unheart
