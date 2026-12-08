# Goes down one at a time (16 blocks at most) to an empty spot with solid ground below: no water, lava or leaves
execute if block ~ ~ ~ #daisukes:blind_spot/cell unless block ~ ~-1 ~ #minecraft:replaceable unless block ~ ~-1 ~ #minecraft:leaves run return 1
scoreboard players add #step daisukes.bspot 1
execute if score #step daisukes.bspot matches 17.. run return fail
tp @s ~ ~-1 ~
execute at @s run return run function daisukes:modifiers/blind_spot/probe_down
