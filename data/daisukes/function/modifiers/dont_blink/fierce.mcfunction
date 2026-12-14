# As the new creaking: its owner, and 80 % more speed and damage than a normal one
scoreboard players operation @s daisukes.heart = #me daisukes.heart
attribute @s minecraft:movement_speed modifier add daisukes:dont_blink 0.8 add_multiplied_base
attribute @s minecraft:attack_damage modifier add daisukes:dont_blink 0.8 add_multiplied_base
tag @s remove daisukes.heart_new
