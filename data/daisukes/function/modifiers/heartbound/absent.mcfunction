# As the player who comes back (from dying, creative, disconnecting): their creaking (if still around) crumbles and
# another one comes 5 s later (or more, if they still had longer to wait)
scoreboard players operation #o daisukes.heart = @s daisukes.heart
execute as @e[type=minecraft:creaking,tag=daisukes.heart_creaking] if score @s daisukes.heart = #o daisukes.heart at @s run function daisukes:modifiers/heartbound/crumble
tag @s remove daisukes.heart_bound
execute unless score @s daisukes.heart_t matches 100.. run scoreboard players set @s daisukes.heart_t 100
