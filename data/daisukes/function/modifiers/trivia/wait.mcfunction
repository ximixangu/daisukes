# Com al jugador amb una pregunta pendent. Si el dialeg se li pot haver tancat sense contestar (el tick d'abans no hi
# era: fora del joc, als credits del final...; o ha canviat de dimensio: pantalla de carrega), se li torna a ensenyar al
# cap de 2 s, i mentrestant el temps per contestar no corre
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
