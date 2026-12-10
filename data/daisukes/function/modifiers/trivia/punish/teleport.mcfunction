# Like an enderman: to a random safe spot up to 24 blocks away, no higher than they are, and blind for 3 s. With
# nowhere to land (over the void...): blindness instead
execute store result storage daisukes:trivia h.y int 1 run data get entity @s Pos[1]
particle minecraft:portal ~ ~1 ~ 0.3 0.6 0.3 0.5 60
playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 1 1
scoreboard players set #ok daisukes.trivia 0
execute store success score #ok daisukes.trivia run function daisukes:modifiers/trivia/punish/teleport_go with storage daisukes:trivia h
execute if score #ok daisukes.trivia matches 0 run return run function daisukes:modifiers/trivia/punish/blindness
effect give @s minecraft:blindness 3 0
execute at @s run particle minecraft:portal ~ ~1 ~ 0.3 0.6 0.3 0.5 60
execute at @s run playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 1 1
