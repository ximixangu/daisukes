# Com al jugador que encara no te compte enrere (s'acaba d'activar, o entra per primer cop): la primera pregunta,
# d'aqui a #first segons i fins a 5 s mes. Si li quedava res d'un altre cop (no hi era quan es va desactivar), fora
execute if entity @s[tag=daisukes.trivia_ask] run dialog clear @s
tag @s remove daisukes.trivia_ask
function daisukes:modifiers/trivia/linger_stop
execute store result score @s daisukes.trivia_t run random value 0..100
scoreboard players operation @s daisukes.trivia_t += #first_t daisukes.trivia
