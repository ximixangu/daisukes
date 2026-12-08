# As a burning player who just touched water, at their feet: goes out with a "tsss" and a puff of steam.
# When fully cooled the chime will play (heat_w 2)
scoreboard players set @s daisukes.heat_b 0
scoreboard players set @s daisukes.heat_w 2

playsound minecraft:entity.generic.extinguish_fire player @a ~ ~ ~ 0.7 1
particle minecraft:cloud ~ ~1 ~ 0.3 0.4 0.3 0.02 6
particle minecraft:white_smoke ~ ~1.3 ~ 0.25 0.3 0.25 0.02 6
