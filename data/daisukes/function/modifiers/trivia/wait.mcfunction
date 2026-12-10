# As a player with a question pending. If the dialog may have closed without an answer (they weren't around the tick
# before: out of the game, in the end credits...; or they changed dimension: loading screen), it's shown again 2 s
# later, and meanwhile the time to answer doesn't run
function daisukes:modifiers/trivia/where
scoreboard players operation #gap daisukes.trivia = #now daisukes.trivia
scoreboard players operation #gap daisukes.trivia -= @s daisukes.trivia_g
execute if score #gap daisukes.trivia matches 2.. run scoreboard players set @s daisukes.trivia_s 40
execute unless score @s daisukes.trivia_w = #w daisukes.trivia run scoreboard players set @s daisukes.trivia_s 40
scoreboard players operation @s daisukes.trivia_g = #now daisukes.trivia
scoreboard players operation @s daisukes.trivia_w = #w daisukes.trivia
execute if score @s daisukes.trivia_s matches 1.. run return run function daisukes:modifiers/trivia/again
scoreboard players remove @s daisukes.trivia_t 1
execute if score @s daisukes.trivia_t matches ..0 run function daisukes:modifiers/trivia/timeout
