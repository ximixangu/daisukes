# As a player who just respawned: the punishments that lasted end, and if they had a question (the death screen closed
# the dialog), it's shown again in 2 s
scoreboard players reset @s daisukes.trivia_d
function daisukes:modifiers/trivia/linger_stop
execute if entity @s[tag=daisukes.trivia_ask] run scoreboard players set @s daisukes.trivia_s 40
