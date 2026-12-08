# As a player who just jumped, from where they were.
# Where they were: fading sparks and a trail to where they appeared
particle minecraft:reverse_portal ~ ~1 ~ 0.2 0.4 0.2 0.02 8
data modify storage daisukes:ender_step fx.to set from entity @s Pos
function daisukes:modifiers/ender_step/trail with storage daisukes:ender_step fx

# Where they arrive: sparkles gathering and a short soft sound, alternating two notes like footsteps
execute at @s run particle minecraft:portal ~ ~0.9 ~ 0.2 0.4 0.2 0.5 14
scoreboard players add #foot daisukes.ender_step 1
execute if score #foot daisukes.ender_step matches 2.. run scoreboard players set #foot daisukes.ender_step 0
execute if score #foot daisukes.ender_step matches 0 at @s run playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 0.12 1.6
execute if score #foot daisukes.ender_step matches 1 at @s run playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 0.12 1.85

# The block where they appeared is where they are now (not a new step)
execute store result score @s daisukes.ender_step_x run data get storage daisukes:ender_step fx.to[0]
execute store result score @s daisukes.ender_step_z run data get storage daisukes:ender_step fx.to[2]
