# Exiled: to a safe spot some 150 blocks away, in a random direction. In the Overworld (or Fahare's) on the surface; in
# the Nether, no higher than they are (not on the roof). Elsewhere, or with nowhere to land (ocean, void...): the
# teleport punishment instead
function daisukes:modifiers/trivia/where
execute unless score #w daisukes.trivia matches 0..1 unless score #w daisukes.trivia matches 3 run return run function daisukes:modifiers/trivia/punish/teleport
data modify storage daisukes:trivia h.top set value 319
execute if score #w daisukes.trivia matches 1 store result storage daisukes:trivia h.top int 1 run data get entity @s Pos[1]
execute store result storage daisukes:trivia h.yaw int 1 run random value -180..179
scoreboard players set #ok daisukes.trivia 0
execute store success score #ok daisukes.trivia run function daisukes:modifiers/trivia/punish/exile_go with storage daisukes:trivia h
execute if score #ok daisukes.trivia matches 0 run return run function daisukes:modifiers/trivia/punish/teleport
particle minecraft:reverse_portal ~ ~1 ~ 0.3 0.6 0.3 0.3 80
playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 1 0.5
execute at @s run particle minecraft:reverse_portal ~ ~1 ~ 0.3 0.6 0.3 0.3 80
execute at @s run playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 1 0.5
