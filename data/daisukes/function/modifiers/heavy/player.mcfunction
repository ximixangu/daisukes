# Feet height, in hundredths of a block
execute store result score #y daisukes.weight run data get entity @s Pos[1] 100

# First time, just respawned, or climbing, swimming, flying, gliding or riding: not falling
execute unless score @s daisukes.weight = @s daisukes.weight run return run function daisukes:modifiers/heavy/reset
execute if score @s daisukes.weight_dead matches 1.. run return run function daisukes:modifiers/heavy/reset
execute if predicate daisukes:heavy/no_fall run return run function daisukes:modifiers/heavy/reset

# In the air: keep how far they've fallen (the height they jumped from isn't touched)
execute unless predicate daisukes:heavy/on_ground run return run execute store result score @s daisukes.weight_fall run data get entity @s fall_distance 100

# On the ground: hundredths of a block below where they jumped
scoreboard players operation #n daisukes.weight = @s daisukes.weight
scoreboard players operation #n daisukes.weight -= #y daisukes.weight

# They fell if they came from the air and are low enough (#min). If they went down much more than they fell (#margin:
# a pearl, a teleport), it doesn't count
scoreboard players operation #max daisukes.weight = @s daisukes.weight_fall
scoreboard players operation #max daisukes.weight += #margin daisukes.weight
execute if score @s daisukes.weight_fall matches 1.. if score #n daisukes.weight >= #min daisukes.weight if score #n daisukes.weight <= #max daisukes.weight run function daisukes:modifiers/heavy/land

function daisukes:modifiers/heavy/reset
