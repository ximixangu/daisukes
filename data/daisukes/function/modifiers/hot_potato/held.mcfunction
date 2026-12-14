# The holder is gone (died, left, vanished): it explodes wherever the potato is
execute unless entity @e[tag=daisukes.hot_potato_holder] run return run function daisukes:modifiers/hot_potato/explode

# The potato floats over the holder's head (the nearest one, in case someone returns with another game's tag) and
# spins. teleport_duration makes it follow smoothly; right after a pass it's 6 and you can see it fly
execute at @e[type=item_display,tag=daisukes.hot_potato] as @e[tag=daisukes.hot_potato_holder,sort=nearest,limit=1] at @s anchored eyes positioned ^ ^ ^ as @e[type=item_display,tag=daisukes.hot_potato] rotated as @s run tp @s ~ ~0.7 ~ ~9 0
execute if score #held daisukes.hot_potato matches 6 as @e[type=item_display,tag=daisukes.hot_potato] run data merge entity @s {teleport_duration: 3}

# A small flame on top, like a fuse, and sparks in the last 3 seconds
execute at @e[type=item_display,tag=daisukes.hot_potato] run particle minecraft:small_flame ~ ~0.25 ~ 0.02 0.02 0.02 0.005 1
execute if score #time daisukes.hot_potato matches ..60 at @e[type=item_display,tag=daisukes.hot_potato] run particle minecraft:electric_spark ~ ~0.2 ~ 0.12 0.12 0.12 0.03 2

# Countdown
scoreboard players remove #time daisukes.hot_potato 1
scoreboard players add #held daisukes.hot_potato 1
execute store result bossbar daisukes:hot_potato value run scoreboard players get #time daisukes.hot_potato
execute if score #time daisukes.hot_potato matches ..0 run return run function daisukes:modifiers/hot_potato/explode
scoreboard players operation #s daisukes.hot_potato = #time daisukes.hot_potato
scoreboard players operation #s daisukes.hot_potato %= #20 daisukes.hot_potato
execute if score #held daisukes.hot_potato matches 1 run function daisukes:modifiers/hot_potato/second
execute if score #s daisukes.hot_potato matches 0 run function daisukes:modifiers/hot_potato/second
execute if score #s daisukes.hot_potato matches 10 if score #time daisukes.hot_potato matches ..60 run function daisukes:modifiers/hot_potato/second

# Pass it: the holder (a player) hit someone (not in the first half second)
execute if score #held daisukes.hot_potato matches 10.. at @e[type=item_display,tag=daisukes.hot_potato] as @a[tag=daisukes.hot_potato_holder,distance=..8,scores={daisukes.hot_potato_hit=1..}] at @s run function daisukes:modifiers/hot_potato/pass
