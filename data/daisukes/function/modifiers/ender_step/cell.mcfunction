# One more column ahead, at feet height. #steps = columns left to the destination
scoreboard players remove #steps daisukes.ender_step 1
execute if score #steps daisukes.ender_step matches 0 run return run function daisukes:modifiers/ender_step/step

# The middle one (sprinting) is jumped over: no fences or walls (1.5 high), and room at head height
execute if block ~ ~ ~ #minecraft:fences run return 0
execute if block ~ ~ ~ #minecraft:walls run return 0
execute if block ~ ~ ~ #minecraft:fence_gates[open=false] run return 0
execute positioned ~ ~1 ~ unless predicate daisukes:ender_step/open run return 0
function daisukes:modifiers/ender_step/path with storage daisukes:ender_step dir
