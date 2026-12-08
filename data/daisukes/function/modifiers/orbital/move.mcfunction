# The ender one doesn't orbit: it jumps elsewhere every second
execute if entity @s[tag=daisukes.orb_ender] run function daisukes:modifiers/orbital/ender/blink
# The rest orbit the head: copper slowly, slime bits fast and backwards
execute if entity @s[tag=daisukes.orb_fast,tag=!daisukes.orb_left] rotated as @s run rotate @s ~9 0
execute if entity @s[tag=daisukes.orb_fast,tag=daisukes.orb_left] rotated as @s run rotate @s ~-9 0
execute if entity @s[tag=daisukes.orb_slow,tag=!daisukes.orb_left] rotated as @s run rotate @s ~2.5 0
execute if entity @s[tag=daisukes.orb_slow,tag=daisukes.orb_left] rotated as @s run rotate @s ~-2.5 0
execute if entity @s[tag=!daisukes.orb_fast,tag=!daisukes.orb_slow,tag=!daisukes.orb_ender,tag=!daisukes.orb_left] rotated as @s run rotate @s ~4 0
execute if entity @s[tag=!daisukes.orb_fast,tag=!daisukes.orb_slow,tag=!daisukes.orb_ender,tag=daisukes.orb_left] rotated as @s run rotate @s ~-4 0
# 1.8 blocks from the eyes; closer if there's a wall (it must be hittable)
execute rotated as @s positioned ^ ^ ^1.8 if block ~ ~ ~ #minecraft:replaceable run return run function daisukes:modifiers/orbital/place
execute rotated as @s positioned ^ ^ ^1.1 if block ~ ~ ~ #minecraft:replaceable run return run function daisukes:modifiers/orbital/place
execute rotated as @s positioned ^ ^ ^0.5 run function daisukes:modifiers/orbital/place
