# Com a cada jugador viu (no espectador), on es
tag @s add daisukes.trivia
execute unless score @s daisukes.trivia_t = @s daisukes.trivia_t run function daisukes:modifiers/trivia/first
execute if score @s daisukes.trivia_d matches 1.. run function daisukes:modifiers/trivia/died
# Una carbassa del castig que ja no toca (un altre modificador l'havia guardada i l'ha tornat), fora
execute unless entity @s[tag=daisukes.trivia_pump] if items entity @s armor.head *[minecraft:custom_data~{daisukes_trivia: {}}] run item replace entity @s armor.head with minecraft:air
execute if score @s daisukes.trivia_e matches 1.. run function daisukes:modifiers/trivia/linger
execute if entity @s[tag=daisukes.trivia_ask] run return run function daisukes:modifiers/trivia/wait
# Sense pregunta: compte enrere. Un segon abans de la seguent, dos tocs suaus (com a Arrow Rush)
scoreboard players remove @s daisukes.trivia_t 1
execute if score @s daisukes.trivia_t matches 20 run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.6 1
execute if score @s daisukes.trivia_t matches 10 run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.6 1.4
execute if score @s daisukes.trivia_t matches ..0 run function daisukes:modifiers/trivia/ask
