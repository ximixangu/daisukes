# Jelly legs: they can't jump for 60 s (jelly_off). Again while it lasts: 60 s more
attribute @s minecraft:jump_strength modifier remove daisukes:trivia_jelly
attribute @s minecraft:jump_strength modifier add daisukes:trivia_jelly -1 add_multiplied_total
scoreboard players set @s daisukes.trivia_jelly 1200
tag @s add daisukes.trivia_linger
playsound minecraft:entity.slime.squish_small player @a ~ ~ ~ 1 0.6
