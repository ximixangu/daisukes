# As a player, at their feet. Same system as cursed_potato or item_drop: every tick adds a random value (1..5, 3 on
# average) and at the threshold junk comes. For more junk lower the thresholds (or raise them for less)

# Inventory: at 60, about once a second
execute store result score #junk_add daisukes.math run random value 1..5
scoreboard players operation @s daisukes.junk += #junk_add daisukes.math
execute if score @s daisukes.junk matches 60.. run function daisukes:modifiers/junk/stuff

# Ground: at 45, about once every 0.75 s
execute store result score #junk_add daisukes.math run random value 1..5
scoreboard players operation @s daisukes.junk_drop += #junk_add daisukes.math
execute if score @s daisukes.junk_drop matches 45.. run function daisukes:modifiers/junk/drop
