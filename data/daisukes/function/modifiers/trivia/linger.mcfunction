# Com al jugador amb un castig que dura (daisukes.trivia_e ticks): quan s'acaba, el que toca
scoreboard players remove @s daisukes.trivia_e 1
execute if score @s daisukes.trivia_e matches 1.. run return 0
function daisukes:modifiers/trivia/linger_end
