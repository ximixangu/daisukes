# During the warning, once a second (#t a multiple of 20): a tick for each player with a partner
scoreboard players operation #s daisukes.swap = #t daisukes.swap
scoreboard players operation #s daisukes.swap %= #20 daisukes.swap
execute if score #s daisukes.swap matches 0 as @e[type=minecraft:player,scores={daisukes.swap_pair=1..}] at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 1 1.6
