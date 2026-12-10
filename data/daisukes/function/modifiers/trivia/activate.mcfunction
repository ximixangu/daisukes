# Trivia. Every #every seconds each player gets a question (bank) in a dialog that can't be closed: the four answers in
# a random order (perm), and the buttons run /trigger daisukes.trivia_a set 1..4. Right: no punishment; wrong, or out
# of time (#answer seconds): the question's punishment (punish/). Per player: daisukes.trivia_t (ticks until the next
# question, or left to answer it), _q (the question), _r (the order), _s (ticks until it's shown again), _g and _w (tick
# and dimension of the last time they were around), the tag daisukes.trivia_ask (question pending), and a timer for
# each punishment that lasts (see linger)
scoreboard objectives add daisukes.trivia dummy
scoreboard objectives add daisukes.trivia_a trigger
scoreboard objectives add daisukes.trivia_t dummy
scoreboard objectives add daisukes.trivia_q dummy
scoreboard objectives add daisukes.trivia_r dummy
scoreboard objectives add daisukes.trivia_s dummy
scoreboard objectives add daisukes.trivia_g dummy
scoreboard objectives add daisukes.trivia_w dummy
scoreboard objectives add daisukes.trivia_d deathCount
# Timers, in ticks: creeper fuse, pumpkin, jelly legs, frail, brittle, dizzy, levitation, hunger (players) and cobwebs
# (markers)
scoreboard objectives add daisukes.trivia_boom dummy
scoreboard objectives add daisukes.trivia_pump dummy
scoreboard objectives add daisukes.trivia_jelly dummy
scoreboard objectives add daisukes.trivia_frail dummy
scoreboard objectives add daisukes.trivia_brittle dummy
scoreboard objectives add daisukes.trivia_dizzy dummy
scoreboard objectives add daisukes.trivia_lev dummy
scoreboard objectives add daisukes.trivia_hunger dummy
scoreboard objectives add daisukes.trivia_web dummy

# ================================ SETTINGS ================================
# Seconds between questions (from the moment the last one was answered)
scoreboard players set #every daisukes.trivia 10
# Seconds to answer
scoreboard players set #answer daisukes.trivia 10
# Seconds until the first one (for each player, up to 5 s more at random)
scoreboard players set #first daisukes.trivia 2
# ==========================================================================

execute if score #every daisukes.trivia matches ..9 run scoreboard players set #every daisukes.trivia 10
execute if score #every daisukes.trivia matches 3601.. run scoreboard players set #every daisukes.trivia 3600
execute if score #answer daisukes.trivia matches ..4 run scoreboard players set #answer daisukes.trivia 5
execute if score #answer daisukes.trivia matches 301.. run scoreboard players set #answer daisukes.trivia 300
execute if score #first daisukes.trivia matches ..1 run scoreboard players set #first daisukes.trivia 2
execute if score #first daisukes.trivia matches 3601.. run scoreboard players set #first daisukes.trivia 3600

scoreboard players set #4 daisukes.trivia 4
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

# The questions (bank) and the list 0, 1, 2... (all); the deck of the ones that haven't come up yet; the 24 orders
function daisukes:modifiers/trivia/bank
data modify storage daisukes:trivia all set value []
scoreboard players set #i daisukes.trivia 0
execute store result score #n daisukes.trivia run data get storage daisukes:trivia bank
execute if score #n daisukes.trivia matches 1.. run function daisukes:modifiers/trivia/fill
data modify storage daisukes:trivia deck set value []
data modify storage daisukes:trivia perm set value [[0, 1, 2, 3], [0, 1, 3, 2], [0, 2, 1, 3], [0, 2, 3, 1], [0, 3, 1, 2], [0, 3, 2, 1], [1, 0, 2, 3], [1, 0, 3, 2], [1, 2, 0, 3], [1, 2, 3, 0], [1, 3, 0, 2], [1, 3, 2, 0], [2, 0, 1, 3], [2, 0, 3, 1], [2, 1, 0, 3], [2, 1, 3, 0], [2, 3, 0, 1], [2, 3, 1, 0], [3, 0, 1, 2], [3, 0, 2, 1], [3, 1, 0, 2], [3, 1, 2, 0], [3, 2, 0, 1], [3, 2, 1, 0]]

execute as @a run function daisukes:modifiers/trivia/first
