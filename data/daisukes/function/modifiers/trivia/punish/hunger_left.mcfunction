# As a player: in #n, their hunger points plus their whole saturation points
execute store result score #n daisukes.trivia run data get entity @s foodLevel
execute store result score #s daisukes.trivia run data get entity @s foodSaturationLevel
scoreboard players operation #n daisukes.trivia += #s daisukes.trivia
