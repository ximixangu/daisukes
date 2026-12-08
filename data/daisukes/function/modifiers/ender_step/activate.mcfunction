scoreboard objectives add daisukes.ender_step dummy
# Block (x, z) where each player was the previous tick
scoreboard objectives add daisukes.ender_step_x dummy
scoreboard objectives add daisukes.ender_step_z dummy

# =====================================================================
#  SETTINGS
# =====================================================================
# Blocks skipped when stepping onto the next one, walking and sprinting (min 1)
scoreboard players set #walk daisukes.ender_step 1
scoreboard players set #run daisukes.ender_step 2
# Wait between jumps up, in ticks (20 = 1 s)
scoreboard players set #jump daisukes.ender_step 8
# Wait between "not this way" warnings, in ticks
scoreboard players set #bump daisukes.ender_step 10
# How many blocks a jump can go down, as a negative number (-3: the most without fall damage)
scoreboard players set #drop daisukes.ender_step -3
# =====================================================================

# Intro: End sparkles around every player
execute as @e[type=player,gamemode=!spectator] at @s run function daisukes:modifiers/ender_step/intro
