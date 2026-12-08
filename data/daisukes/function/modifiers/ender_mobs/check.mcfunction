# As a watched mob, at its feet (one tick in 8). Some sparkles, like an enderman; if it took damage since the last
# check it jumps; otherwise maybe a random jump
particle minecraft:portal ~ ~1 ~ 0.25 0.5 0.25 0.3 2
scoreboard players set #hurt daisukes.em 0
execute if score #any_damage daisukes.em matches 1 run function daisukes:modifiers/ender_mobs/hurt_time
scoreboard players set #force daisukes.em 0
execute if score #hurt daisukes.em matches 1 run return run function daisukes:modifiers/ender_mobs/blink
execute if score #chance daisukes.em matches 1.. if predicate daisukes:ender_mobs/random run function daisukes:modifiers/ender_mobs/random
