# Com al jugador: res de Trivia (si tenia una pregunta, el dialeg es tanca; els castigs que duren s'acaben)
execute if entity @s[tag=daisukes.trivia_ask] run dialog clear @s
function daisukes:modifiers/trivia/linger_stop
tag @s remove daisukes.trivia_ask
tag @s remove daisukes.trivia
