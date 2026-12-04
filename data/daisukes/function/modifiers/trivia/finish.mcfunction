# Com al jugador: la pregunta ja no esta pendent, i la seguent d'aqui a #every segons
tag @s remove daisukes.trivia_ask
scoreboard players set @s daisukes.trivia_s 0
scoreboard players operation @s daisukes.trivia_t = #every_t daisukes.trivia
scoreboard players reset @s daisukes.trivia_a
