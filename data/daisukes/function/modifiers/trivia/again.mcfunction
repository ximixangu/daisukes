# As a player waiting for their question to be shown again: when it's time, with the full time to answer
scoreboard players remove @s daisukes.trivia_s 1
execute if score @s daisukes.trivia_s matches 1.. run return 0
scoreboard players operation @s daisukes.trivia_t = #answer_t daisukes.trivia
scoreboard players enable @s daisukes.trivia_a
function daisukes:modifiers/trivia/show
