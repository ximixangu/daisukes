# As the entity, at the landing spot (block center, on the ground): sparkles where it was, then the jump
scoreboard players set #done daisukes.tp 1
execute at @s run particle minecraft:portal ~ ~1 ~ 0.5 0.5 0.5 0.1 30
tp @s ~ ~ ~
return 1
