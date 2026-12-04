# Com al jugador que acaba de reviure: el castig que durava s'acaba, i si tenia una pregunta (la pantalla de mort li ha
# tancat el dialeg), se li torna a ensenyar al cap de 2 s
scoreboard players reset @s daisukes.trivia_d
function daisukes:modifiers/trivia/linger_stop
execute if entity @s[tag=daisukes.trivia_ask] run scoreboard players set @s daisukes.trivia_s 40
