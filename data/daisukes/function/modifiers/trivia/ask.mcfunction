# As a player: a new question, at random from the ones that haven't come up yet (when none are left, they all go back
# into the deck), with the answers in one of the 24 orders. Without any questions at all, nothing
execute unless data storage daisukes:trivia all[0] run return run scoreboard players operation @s daisukes.trivia_t = #every_t daisukes.trivia
execute unless data storage daisukes:trivia deck[0] run data modify storage daisukes:trivia deck set from storage daisukes:trivia all
execute store result score #n daisukes.trivia run data get storage daisukes:trivia deck
execute store result storage daisukes:trivia m.max int 1 run scoreboard players remove #n daisukes.trivia 1
data modify storage daisukes:trivia m.i set value 0
execute if score #n daisukes.trivia matches 1.. run function daisukes:modifiers/trivia/roll with storage daisukes:trivia m
function daisukes:modifiers/trivia/draw with storage daisukes:trivia m
execute store result score @s daisukes.trivia_r run random value 0..23
tag @s add daisukes.trivia_ask
scoreboard players set @s daisukes.trivia_s 0
scoreboard players operation @s daisukes.trivia_t = #answer_t daisukes.trivia
scoreboard players set @s daisukes.trivia_a 0
scoreboard players enable @s daisukes.trivia_a
function daisukes:modifiers/trivia/show
