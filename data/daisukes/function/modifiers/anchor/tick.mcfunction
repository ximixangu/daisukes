scoreboard players add #time daisukes.anchor 1
# Each player can break at most once per tick (pressing Q very fast on a glowing stack, two marked items can arrive in
# the same tick: only the first counts)
tag @a[tag=daisukes.anchor_once] remove daisukes.anchor_once
# Over time: 7 links and 15 s of pause (at 40 s); 10 links and 10 s of pause (at 80 s)
execute if score #time daisukes.anchor matches 800 run function daisukes:modifiers/anchor/stage {total: 10, every: 400}
execute if score #time daisukes.anchor matches 1600 run function daisukes:modifiers/anchor/stage {total: 10, every: 400}

# New items on the ground (first of all: if someone just dropped their glowing item, it counts now)
execute as @e[type=minecraft:item,tag=!daisukes.anchor_seen] run function daisukes:modifiers/anchor/item

# 0 waiting, 1 falling, 2 chain coming out, 3 chained, 4 freeing. In reverse: when a phase moves to the next, the next
# starts on the following tick
execute if score #phase daisukes.anchor matches 4 run function daisukes:modifiers/anchor/release
execute if score #phase daisukes.anchor matches 3 run function daisukes:modifiers/anchor/held
execute if score #phase daisukes.anchor matches 2 run function daisukes:modifiers/anchor/chain_out
execute if score #phase daisukes.anchor matches 1 run function daisukes:modifiers/anchor/fall
execute if score #phase daisukes.anchor matches 0 run function daisukes:modifiers/anchor/idle

execute as @e[type=minecraft:block_display,tag=daisukes.anchor_ring,tag=daisukes.anchor_pop] run function daisukes:modifiers/anchor/pop_tick
# Intro chains and flying links
execute as @e[type=minecraft:block_display,tag=daisukes.anchor_intro] run function daisukes:modifiers/anchor/intro_step
execute as @e[type=minecraft:block_display,tag=daisukes.anchor_shard] run function daisukes:modifiers/anchor/shard_tick
scoreboard players add #sweep daisukes.anchor 1
execute if score #sweep daisukes.anchor matches 20.. run function daisukes:modifiers/anchor/sweep
