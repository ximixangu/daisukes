# As a laser. Age in ticks
scoreboard players add @s daisukes.laser 1

# On birth it extends from the center; after covering the 24 blocks (96 ticks) it shrinks and disappears
execute if score @s daisukes.laser matches 2 run data merge entity @s {start_interpolation: 0, interpolation_duration: 6, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], translation: [-12f, -0.05f, -0.05f], scale: [24f, 0.1f, 0.1f]}}
execute if score @s daisukes.laser matches 97 run data merge entity @s {start_interpolation: 0, interpolation_duration: 6, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], translation: [0f, -0.05f, -0.05f], scale: [0f, 0.1f, 0.1f]}}
execute if score @s daisukes.laser matches 104.. run return run kill @s
execute if score @s daisukes.laser matches 97.. run return 0

# Light at the ends and a hum every second (low or high by color; louder the closer)
particle minecraft:end_rod ^12 ^ ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-12 ^ ^ 0 0 0 0 1 force
scoreboard players operation #pulse daisukes.laser = @s daisukes.laser
scoreboard players operation #pulse daisukes.laser %= #20 daisukes.math
execute if score #pulse daisukes.laser matches 0 if entity @s[tag=daisukes.laser_low] run playsound minecraft:block.beacon.ambient hostile @a ~ ~ ~ 1.2 0.7
execute if score #pulse daisukes.laser matches 0 if entity @s[tag=daisukes.laser_high] run playsound minecraft:block.beacon.ambient hostile @a ~ ~ ~ 1.2 1.5

# Moves 0.25 blocks (5 blocks/s). #b0 and #b1 = where it was and where it is, on its axis of movement (tenths of a
# block)
scoreboard players set #axis daisukes.laser 0
execute if entity @s[tag=daisukes.laser_x] run scoreboard players set #axis daisukes.laser 1
execute if score #axis daisukes.laser matches 0 store result score #b0 daisukes.laser run data get entity @s Pos[2] 10
execute if score #axis daisukes.laser matches 1 store result score #b0 daisukes.laser run data get entity @s Pos[0] 10
tp @s ^ ^ ^0.25
execute if score #axis daisukes.laser matches 0 store result score #b1 daisukes.laser run data get entity @s Pos[2] 10
execute if score #axis daisukes.laser matches 1 store result score #b1 daisukes.laser run data get entity @s Pos[0] 10
execute store result score #h daisukes.laser run data get entity @s Pos[1] 10

# Players within the beam's reach (it's 24 blocks long)
execute as @e[type=player,gamemode=!spectator,distance=..12.5] run function daisukes:modifiers/laser_limbo/cross
