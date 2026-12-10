# As each living player (not a spectator), at their feet
tag @s add daisukes.trivia
execute unless score @s daisukes.trivia_t = @s daisukes.trivia_t run function daisukes:modifiers/trivia/first
execute if score @s daisukes.trivia_d matches 1.. run function daisukes:modifiers/trivia/died
# A punishment pumpkin that shouldn't be there anymore (another modifier had stored it and gave it back): off
execute unless score @s daisukes.trivia_pump matches 1.. if items entity @s armor.head *[minecraft:custom_data~{daisukes_trivia: {}}] run item replace entity @s armor.head with minecraft:air
execute if entity @s[tag=daisukes.trivia_linger] run function daisukes:modifiers/trivia/linger
execute if entity @s[tag=daisukes.trivia_ask] run return run function daisukes:modifiers/trivia/wait
# No question: countdown. One second before the next one, two soft ticks (like in Arrow Rush)
scoreboard players remove @s daisukes.trivia_t 1
execute if score @s daisukes.trivia_t matches 20 run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.6 1
execute if score @s daisukes.trivia_t matches 10 run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.6 1.4
execute if score @s daisukes.trivia_t matches ..0 run function daisukes:modifiers/trivia/ask
