# As a player: no more Trivia (a dialog they had open closes; the punishments that last end)
execute if entity @s[tag=daisukes.trivia_ask] run dialog clear @s
function daisukes:modifiers/trivia/linger_stop
tag @s remove daisukes.trivia_ask
tag @s remove daisukes.trivia
