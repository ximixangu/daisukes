# The holder is gone (died, left, vanished): it explodes wherever the potato is
execute unless entity @e[tag=daisukes.potato2_holder] run return run function daisukes:modifiers/hot_potato/explode

# The potato floats over the holder's head (the nearest one, in case someone returns with another game's tag) and
# spins. teleport_duration makes it follow smoothly; right after a pass it's 6 and you can see it fly
execute at @e[type=item_display,tag=daisukes.potato2] as @e[tag=daisukes.potato2_holder,sort=nearest,limit=1] at @s anchored eyes positioned ^ ^ ^ as @e[type=item_display,tag=daisukes.potato2] rotated as @s run tp @s ~ ~0.7 ~ ~9 0
execute if score #held daisukes.potato2 matches 6 as @e[type=item_display,tag=daisukes.potato2] run data merge entity @s {teleport_duration: 3}

# A small flame on top, like a fuse, and sparks in the last 3 seconds
execute at @e[type=item_display,tag=daisukes.potato2] run particle minecraft:small_flame ~ ~0.25 ~ 0.02 0.02 0.02 0.005 1
execute if score #time daisukes.potato2 matches ..60 at @e[type=item_display,tag=daisukes.potato2] run particle minecraft:electric_spark ~ ~0.2 ~ 0.12 0.12 0.12 0.03 2

# Countdown
scoreboard players remove #time daisukes.potato2 1
scoreboard players add #held daisukes.potato2 1
execute store result bossbar daisukes:potato value run scoreboard players get #time daisukes.potato2
execute if score #time daisukes.potato2 matches ..0 run return run function daisukes:modifiers/hot_potato/explode
scoreboard players operation #s daisukes.potato2 = #time daisukes.potato2
scoreboard players operation #s daisukes.potato2 %= #20 daisukes.potato2
execute if score #held daisukes.potato2 matches 1 run function daisukes:modifiers/hot_potato/second
execute if score #s daisukes.potato2 matches 0 run function daisukes:modifiers/hot_potato/second
execute if score #s daisukes.potato2 matches 10 if score #time daisukes.potato2 matches ..60 run function daisukes:modifiers/hot_potato/second

# Pass it: the holder (a player) hit someone (not in the first half second)
execute if score #held daisukes.potato2 matches 10.. at @e[type=item_display,tag=daisukes.potato2] as @a[tag=daisukes.potato2_holder,distance=..8,scores={daisukes.potato2_hit=1..}] at @s run function daisukes:modifiers/hot_potato/pass
