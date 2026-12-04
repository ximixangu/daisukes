# Macro {y}
$spreadplayers ~ ~ 1 12 under $(y) false @s
execute at @s run particle minecraft:portal ~ ~1 ~ 0.3 0.6 0.3 0.5 60
execute at @s run playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 1 1
