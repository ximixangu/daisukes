# As a player, at their feet: time to jump

# Sound pitch: the shorter the interval, the higher (1.0 on the first jump, 1.9 at 10 per second)
#   #tone = 9 * (#first - interval) / (#first - #min), from 0 to 9
scoreboard players operation #tone daisukes.heisenberg = #first daisukes.heisenberg
scoreboard players operation #tone daisukes.heisenberg -= @s daisukes.heis_gap
scoreboard players operation #tone daisukes.heisenberg *= #9 daisukes.heisenberg
scoreboard players operation #span daisukes.heisenberg = #first daisukes.heisenberg
scoreboard players operation #span daisukes.heisenberg -= #min daisukes.heisenberg
execute if score #span daisukes.heisenberg matches 1.. run scoreboard players operation #tone daisukes.heisenberg /= #span daisukes.heisenberg
execute if score #tone daisukes.heisenberg matches 10.. run scoreboard players set #tone daisukes.heisenberg 9
execute if score #tone daisukes.heisenberg matches ..-1 run scoreboard players set #tone daisukes.heisenberg 0
execute store result storage daisukes:heisenberg fx.tone int 1 run scoreboard players get #tone daisukes.heisenberg

# Jumps to a random spot 2 to 12 blocks away (util/teleport)
function daisukes:util/teleport/random {near: 2, far: 12}

# No spot nearby (underwater, boxed in rock...): try again in 0.1 s
execute if score #done daisukes.tp matches 0 run return run scoreboard players set @s daisukes.heis_wait 2

# Sparkles and sound where they arrived
execute at @s run particle minecraft:reverse_portal ~ ~1 ~ 0.3 0.5 0.3 0.05 15
execute at @s run function daisukes:modifiers/heisenberg/sound with storage daisukes:heisenberg fx

# Where they arrived: next tick compares with this position (the jump doesn't count as moving)
data modify storage daisukes:heisenberg pos set from entity @s Pos
execute store result score #x daisukes.heisenberg run data get storage daisukes:heisenberg pos[0] 100
execute store result score #y daisukes.heisenberg run data get storage daisukes:heisenberg pos[1] 100
execute store result score #z daisukes.heisenberg run data get storage daisukes:heisenberg pos[2] 100

# The next one comes #less ticks sooner than this one (at most every #min)
scoreboard players operation @s daisukes.heis_gap -= #less daisukes.heisenberg
execute if score @s daisukes.heis_gap < #min daisukes.heisenberg run scoreboard players operation @s daisukes.heis_gap = #min daisukes.heisenberg
scoreboard players operation @s daisukes.heis_wait = @s daisukes.heis_gap
