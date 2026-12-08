# As a still player. Countdown to the next jump
scoreboard players remove @s daisukes.heis_wait 1

# Warning: portal sparkles around them during the half second before each jump
execute if score @s daisukes.heis_wait matches ..10 run particle minecraft:portal ~ ~1 ~ 0.3 0.5 0.3 0.5 4

execute if score @s daisukes.heis_wait matches ..0 run function daisukes:modifiers/heisenberg/blink
