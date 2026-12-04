# Com al jugador: el castig que dura acaba ara (el creeper esclata, la carbassa i les cames de gelatina se'n van)
execute if entity @s[tag=daisukes.trivia_boom] run function daisukes:modifiers/trivia/punish/creeper_boom
execute if entity @s[tag=daisukes.trivia_pump] run function daisukes:modifiers/trivia/punish/pumpkin_off
execute if entity @s[tag=daisukes.trivia_jelly] run function daisukes:modifiers/trivia/punish/jelly_off
scoreboard players reset @s daisukes.trivia_e
