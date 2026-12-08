# As a new mob near a player: watched, with a phase (0 to 7, in turns) that says which tick in 8 it's checked. With two
# players nearby it shows up twice in the same tick: only the first counts
execute if entity @s[tag=daisukes.em_mob] run return 0
tag @s add daisukes.em_mob
# Starting HurtTime, the max: damage from before doesn't count
scoreboard players set @s daisukes.em_ht 10
scoreboard players add #rr daisukes.em 1
execute if score #rr daisukes.em matches 8.. run scoreboard players set #rr daisukes.em 0
execute if score #rr daisukes.em matches 0 run return run tag @s add daisukes.em_0
execute if score #rr daisukes.em matches 1 run return run tag @s add daisukes.em_1
execute if score #rr daisukes.em matches 2 run return run tag @s add daisukes.em_2
execute if score #rr daisukes.em matches 3 run return run tag @s add daisukes.em_3
execute if score #rr daisukes.em matches 4 run return run tag @s add daisukes.em_4
execute if score #rr daisukes.em matches 5 run return run tag @s add daisukes.em_5
execute if score #rr daisukes.em matches 6 run return run tag @s add daisukes.em_6
tag @s add daisukes.em_7
