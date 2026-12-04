# Macro {i}: com al jugador, la pregunta de la posicio i de la baralla passa a ser la seva i surt de la baralla
$execute store result score @s daisukes.trivia_q run data get storage daisukes:trivia deck[$(i)]
$data remove storage daisukes:trivia deck[$(i)]
