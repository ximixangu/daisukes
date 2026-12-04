# Tot fora: qui te el dialeg obert el perd, i els castigs que duren s'acaben (sense fer-se)
execute as @a run function daisukes:modifiers/trivia/clean
execute as @e[type=minecraft:marker,tag=daisukes.trivia_web] at @s run function daisukes:modifiers/trivia/punish/web_off
scoreboard objectives remove daisukes.trivia
scoreboard objectives remove daisukes.trivia_a
scoreboard objectives remove daisukes.trivia_t
scoreboard objectives remove daisukes.trivia_q
scoreboard objectives remove daisukes.trivia_r
scoreboard objectives remove daisukes.trivia_s
scoreboard objectives remove daisukes.trivia_e
scoreboard objectives remove daisukes.trivia_g
scoreboard objectives remove daisukes.trivia_w
scoreboard objectives remove daisukes.trivia_d
data remove storage daisukes:trivia bank
data remove storage daisukes:trivia all
data remove storage daisukes:trivia deck
data remove storage daisukes:trivia perm
data remove storage daisukes:trivia cur
data remove storage daisukes:trivia show
data remove storage daisukes:trivia m
data remove storage daisukes:trivia h
data remove storage daisukes:trivia time
