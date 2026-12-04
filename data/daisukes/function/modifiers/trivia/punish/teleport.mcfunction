# Com un enderman: a un lloc segur a l'atzar, fins a 12 blocs, no mes amunt d'on es
execute store result storage daisukes:trivia h.y int 1 run data get entity @s Pos[1]
particle minecraft:portal ~ ~1 ~ 0.3 0.6 0.3 0.5 60
playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 1 1
function daisukes:modifiers/trivia/punish/teleport_go with storage daisukes:trivia h
