# As a player who has no countdown yet (Trivia just started, or they just showed up): the first question, in #first
# seconds plus up to 5 s more. Anything left from another time (they weren't around when it ended) goes
execute if entity @s[tag=daisukes.trivia_ask] run dialog clear @s
tag @s remove daisukes.trivia_ask
function daisukes:modifiers/trivia/linger_stop
execute store result score @s daisukes.trivia_t run random value 0..100
scoreboard players operation @s daisukes.trivia_t += #first_t daisukes.trivia
