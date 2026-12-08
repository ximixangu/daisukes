# As the soul: circles the player (soul_me) like a vex, centered at their eye height.
# Sideways, in waves up and down and, now and then, turning the other way
execute if entity @s[tag=daisukes.soul_ccw] run function daisukes:modifiers/soul_escape/soul/move {x: 0.24, y: 0, z: 0}
execute if entity @s[tag=!daisukes.soul_ccw] run function daisukes:modifiers/soul_escape/soul/move {x: -0.24, y: 0, z: 0}
scoreboard players operation #b daisukes.soul = @s daisukes.soul
scoreboard players operation #b daisukes.soul /= #12 daisukes.soul
scoreboard players operation #b daisukes.soul %= #2 daisukes.soul
execute if score #b daisukes.soul matches 0 at @s run tp @s ~ ~0.05 ~
execute if score #b daisukes.soul matches 1 at @s run tp @s ~ ~-0.05 ~
execute store result score #r daisukes.soul run random value 1..40
execute if score #r daisukes.soul matches 1 run function daisukes:modifiers/soul_escape/soul/turn

# Far away it closes in fast (from 4.5-7 blocks, a bit faster than sprinting: sprinting only makes it wait); between 3
# and 4.5 blocks it slowly tightens the circle; closer, it backs off
execute unless entity @a[tag=daisukes.soul_me,distance=..7] run function daisukes:modifiers/soul_escape/soul/move {x: 0, y: 0, z: 0.5}
execute if entity @a[tag=daisukes.soul_me,distance=4.5..7] run function daisukes:modifiers/soul_escape/soul/move {x: 0, y: 0, z: 0.32}
execute if entity @a[tag=daisukes.soul_me,distance=3..4.5] run function daisukes:modifiers/soul_escape/soul/move {x: 0, y: 0, z: 0.04}
execute if entity @a[tag=daisukes.soul_me,distance=..3] run function daisukes:modifiers/soul_escape/soul/move {x: 0, y: 0, z: -0.1}
# Inside a block it can't be seen or hit: it comes out toward the player (up to 1.5 blocks from them; it enters tunnels)
execute if entity @a[tag=daisukes.soul_me,distance=1.5..] at @s unless block ~ ~0.35 ~ #minecraft:replaceable run function daisukes:modifiers/soul_escape/soul/move {x: 0, y: 0, z: 0.3}

# A whisper every 1.2 s: you can hear where it comes from
scoreboard players operation #b daisukes.soul = @s daisukes.soul
scoreboard players operation #b daisukes.soul %= #24 daisukes.soul
execute if score #b daisukes.soul matches 0 run playsound minecraft:particle.soul_escape hostile @a ~ ~ ~ 0.6 1.5

# Its turn now. If another is already diving at the same player, it waits 0.4-1 s more (they don't come back to back)
execute if score @s daisukes.soul matches 0.. if score #busy daisukes.soul matches 1.. store result score @s daisukes.soul run random value -20..-8
# Otherwise it dives: if it's close and in sight (not inside a block)
execute if score @s daisukes.soul matches 0.. if score #busy daisukes.soul matches 0 if entity @a[tag=daisukes.soul_me,distance=..4.5] at @s if block ~ ~0.35 ~ #minecraft:replaceable run function daisukes:modifiers/soul_escape/soul/aim
