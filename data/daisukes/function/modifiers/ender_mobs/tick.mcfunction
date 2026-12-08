# Clock: world time (each mob's last jump is compared with it)
execute store result score #now daisukes.em run time query gametime

# Player hits since the last tick (on_player_hit): they jump now
execute if score #hits daisukes.em matches 1 run function daisukes:modifiers/ender_mobs/hits

# Without damage of any kind or random jumps there's no need to watch mobs
execute if score #watch daisukes.em matches 0 run return 0

# Each watched mob is checked one tick in 8, by the phase it got (track). Spaced further apart, hits would be missed:
# HurtTime only lasts 10 ticks
scoreboard players operation #ph daisukes.em = #now daisukes.em
scoreboard players operation #ph daisukes.em %= #8 daisukes.em
execute if score #ph daisukes.em matches 0 as @e[tag=daisukes.em_0] at @s run function daisukes:modifiers/ender_mobs/check
execute if score #ph daisukes.em matches 1 as @e[tag=daisukes.em_1] at @s run function daisukes:modifiers/ender_mobs/check
execute if score #ph daisukes.em matches 2 as @e[tag=daisukes.em_2] at @s run function daisukes:modifiers/ender_mobs/check
execute if score #ph daisukes.em matches 3 as @e[tag=daisukes.em_3] at @s run function daisukes:modifiers/ender_mobs/check
execute if score #ph daisukes.em matches 4 as @e[tag=daisukes.em_4] at @s run function daisukes:modifiers/ender_mobs/check
execute if score #ph daisukes.em matches 5 as @e[tag=daisukes.em_5] at @s run function daisukes:modifiers/ender_mobs/check
execute if score #ph daisukes.em matches 6 as @e[tag=daisukes.em_6] at @s run function daisukes:modifiers/ender_mobs/check
execute if score #ph daisukes.em matches 7 as @e[tag=daisukes.em_7] at @s run function daisukes:modifiers/ender_mobs/check

# New mobs near players, every 8 ticks; and every 2 s, drop the ones that moved away
execute if score #ph daisukes.em matches 4 run function daisukes:modifiers/ender_mobs/near with storage daisukes:ender_mobs config
scoreboard players operation #t daisukes.em = #now daisukes.em
scoreboard players operation #t daisukes.em %= #40 daisukes.em
execute if score #t daisukes.em matches 20 run function daisukes:modifiers/ender_mobs/tidy with storage daisukes:ender_mobs config
