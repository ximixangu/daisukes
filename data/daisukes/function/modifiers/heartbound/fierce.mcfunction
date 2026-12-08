# As the new creaking: its owner, and 50 % more speed and damage than a normal one
scoreboard players operation @s daisukes.heart = #me daisukes.heart
attribute @s minecraft:movement_speed modifier add daisukes:heartbound 0.8 add_multiplied_base
attribute @s minecraft:attack_damage modifier add daisukes:heartbound 0.8 add_multiplied_base
tag @s remove daisukes.heart_new
