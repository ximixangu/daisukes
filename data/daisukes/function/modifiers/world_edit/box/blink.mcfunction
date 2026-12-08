# As a box, at its origin, in the last second: the edges blink every 2 ticks
scoreboard players operation #b daisukes.we = @s daisukes.we_t
scoreboard players operation #b daisukes.we %= #4 daisukes.we
execute if score #b daisukes.we matches 0 as @e[type=minecraft:block_display,tag=daisukes.we_edge,distance=..0.01] run data merge entity @s {Glowing: 0b}
execute if score #b daisukes.we matches 2 as @e[type=minecraft:block_display,tag=daisukes.we_edge,distance=..0.01] run data merge entity @s {Glowing: 1b}
