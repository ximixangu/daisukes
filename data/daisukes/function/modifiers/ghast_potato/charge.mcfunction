# As each player. Same system as bone_voyage, thunderstruck and slippery:
# every tick adds a random value (here 1..5, 3 on average) and at 300 a potato comes
execute store result score @s daisukes.ghast_potato_add run random value 1..5
scoreboard players operation @s daisukes.ghast_potato += @s daisukes.ghast_potato_add
execute if score @s daisukes.ghast_potato matches 300.. run function daisukes:modifiers/ghast_potato/try_give
