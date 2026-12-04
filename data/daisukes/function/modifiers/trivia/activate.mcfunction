# Trivia. Cada #every segons, a cada jugador li surt una pregunta (bank) en un dialeg que no es pot tancar: quatre
# respostes en un ordre a l'atzar (perm), i els botons fan /trigger daisukes.trivia_a set 1..4. Si l'encerta, res; si
# falla o se li acaba el temps (#answer segons), el castig de la pregunta (punish/). Per jugador: daisukes.trivia_t
# (ticks fins a la seguent, o per contestar), _q (pregunta), _r (ordre), _s (ticks per tornar-la a ensenyar), _e
# (castig que dura), _g i _w (tick i dimensio de l'ultim cop que hi era) i el tag daisukes.trivia_ask (pregunta pendent)
scoreboard objectives add daisukes.trivia dummy
scoreboard objectives add daisukes.trivia_a trigger
scoreboard objectives add daisukes.trivia_t dummy
scoreboard objectives add daisukes.trivia_q dummy
scoreboard objectives add daisukes.trivia_r dummy
scoreboard objectives add daisukes.trivia_s dummy
scoreboard objectives add daisukes.trivia_e dummy
scoreboard objectives add daisukes.trivia_g dummy
scoreboard objectives add daisukes.trivia_w dummy
scoreboard objectives add daisukes.trivia_d deathCount

# ============================== CONFIGURACIO ==============================
# Segons entre pregunta i pregunta (des que ha contestat l'anterior)
scoreboard players set #every daisukes.trivia 10
# Segons per contestar
scoreboard players set #answer daisukes.trivia 10
# Segons fins a la primera (a cadascu, fins a 5 s mes a l'atzar)
scoreboard players set #first daisukes.trivia 2
# ==========================================================================

execute if score #every daisukes.trivia matches ..9 run scoreboard players set #every daisukes.trivia 10
execute if score #every daisukes.trivia matches 3601.. run scoreboard players set #every daisukes.trivia 3600
execute if score #answer daisukes.trivia matches ..4 run scoreboard players set #answer daisukes.trivia 5
execute if score #answer daisukes.trivia matches 301.. run scoreboard players set #answer daisukes.trivia 300
execute if score #first daisukes.trivia matches ..1 run scoreboard players set #first daisukes.trivia 2
execute if score #first daisukes.trivia matches 3601.. run scoreboard players set #first daisukes.trivia 3600

scoreboard players set #20 daisukes.trivia 20
scoreboard players operation #every_t daisukes.trivia = #every daisukes.trivia
scoreboard players operation #every_t daisukes.trivia *= #20 daisukes.trivia
scoreboard players operation #answer_t daisukes.trivia = #answer daisukes.trivia
scoreboard players operation #answer_t daisukes.trivia *= #20 daisukes.trivia
scoreboard players operation #first_t daisukes.trivia = #first daisukes.trivia
scoreboard players operation #first_t daisukes.trivia *= #20 daisukes.trivia
scoreboard players set #now daisukes.trivia 0
execute store result storage daisukes:trivia m.s int 1 run scoreboard players get #answer daisukes.trivia
function daisukes:modifiers/trivia/time_text with storage daisukes:trivia m

# Les preguntes (bank) i la llista 0, 1, 2... (all); la baralla de les que encara no han sortit; els 24 ordres
function daisukes:modifiers/trivia/bank
data modify storage daisukes:trivia all set value []
scoreboard players set #i daisukes.trivia 0
execute store result score #n daisukes.trivia run data get storage daisukes:trivia bank
execute if score #n daisukes.trivia matches 1.. run function daisukes:modifiers/trivia/fill
data modify storage daisukes:trivia deck set value []
data modify storage daisukes:trivia perm set value [[0, 1, 2, 3], [0, 1, 3, 2], [0, 2, 1, 3], [0, 2, 3, 1], [0, 3, 1, 2], [0, 3, 2, 1], [1, 0, 2, 3], [1, 0, 3, 2], [1, 2, 0, 3], [1, 2, 3, 0], [1, 3, 0, 2], [1, 3, 2, 0], [2, 0, 1, 3], [2, 0, 3, 1], [2, 1, 0, 3], [2, 1, 3, 0], [2, 3, 0, 1], [2, 3, 1, 0], [3, 0, 1, 2], [3, 0, 2, 1], [3, 1, 0, 2], [3, 1, 2, 0], [3, 2, 0, 1], [3, 2, 1, 0]]

execute as @a run function daisukes:modifiers/trivia/first
