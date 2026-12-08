# As a player, at their feet: jumps up. 1.5 blocks, like the top of a normal jump: time to place a block below
# (pillaring). If the ceiling doesn't allow it, only 1
scoreboard players operation @s daisukes.ender_step = #jump daisukes.ender_step
particle minecraft:reverse_portal ~ ~0.5 ~ 0.25 0.3 0.25 0.02 10
execute positioned ~ ~3.3 ~ if predicate daisukes:ender_step/open at @s run tp @s ~ ~1.5 ~
execute positioned ~ ~3.3 ~ unless predicate daisukes:ender_step/open at @s run tp @s ~ ~1 ~
execute at @s run particle minecraft:portal ~ ~0.9 ~ 0.2 0.4 0.2 0.6 16
playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 0.25 1.7
