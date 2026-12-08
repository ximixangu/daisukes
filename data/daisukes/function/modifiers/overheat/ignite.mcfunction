# As a player who just overheated, at their feet: lights up and burns until they touch water.
# It's not real fire (rain doesn't put it out and it burns nothing): flames around and the burn damage
scoreboard players operation @s daisukes.heat = #max daisukes.heat
scoreboard players set @s daisukes.heat_b 1

playsound minecraft:item.firecharge.use player @a ~ ~ ~ 0.5 1.2
particle minecraft:flame ~ ~1 ~ 0.3 0.5 0.3 0.02 12
particle minecraft:smoke ~ ~1.3 ~ 0.25 0.4 0.25 0.02 6
