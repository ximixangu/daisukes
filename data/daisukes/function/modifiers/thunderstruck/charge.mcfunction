# As each player. Same system as bone_voyage, item_drop and cursed_potato: every tick adds a random value (here 1..10,
# 5.5 on average) and at the limit a lightning bolt is due.
# 500 / 5.5 = about 90 ticks (~4.5 s) on average, and never under 50 ticks (2.5 s)
execute store result score @s daisukes.thunder_add run random value 1..10
scoreboard players operation @s daisukes.thunder += @s daisukes.thunder_add

execute if score @s daisukes.thunder matches 500.. at @s run function daisukes:modifiers/thunderstruck/mark
