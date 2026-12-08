# As a player, at their feet. Every tick: did they move since the previous tick or are they still?

# Where they are now, in hundredths of a block (a single read of the player's NBT)
data modify storage daisukes:heisenberg pos set from entity @s Pos
execute store result score #x daisukes.heisenberg run data get storage daisukes:heisenberg pos[0] 100
execute store result score #y daisukes.heisenberg run data get storage daisukes:heisenberg pos[1] 100
execute store result score #z daisukes.heisenberg run data get storage daisukes:heisenberg pos[2] 100
scoreboard players operation #dy daisukes.heisenberg = #y daisukes.heisenberg
scoreboard players operation #dy daisukes.heisenberg -= @s daisukes.heis_y

# Counts as moving:
#  - horizontal movement (walking, sprinting, swimming, riding a horse or a boat, gliding...)
#    Jumping in place, pillaring up or pushing against a wall does NOT count
#  - going up or down fast, half a block per tick or more (a long fall, levitation, bubbles...)
#  - going up or down a ladder, a vine or scaffolding
#  - pressing W/A/S/D after having jumped: until the client confirms the teleport the server ignores its position, and
#    with high ping they would keep jumping forever even while walking
# A player with no saved position (the modifier just activated) counts as having moved
scoreboard players set #moved daisukes.heisenberg 0
execute unless score @s daisukes.heis_x = #x daisukes.heisenberg run scoreboard players set #moved daisukes.heisenberg 1
execute unless score @s daisukes.heis_z = #z daisukes.heisenberg run scoreboard players set #moved daisukes.heisenberg 1
execute unless score #dy daisukes.heisenberg matches -49..49 run scoreboard players set #moved daisukes.heisenberg 1
execute unless score #dy daisukes.heisenberg matches 0 if block ~ ~ ~ #minecraft:climbable run scoreboard players set #moved daisukes.heisenberg 1
execute if score @s daisukes.heis_gap < #first daisukes.heisenberg if predicate daisukes:heisenberg/walking run scoreboard players set #moved daisukes.heisenberg 1

# Moving: everything starts over (the first jump after #first ticks still)
execute if score #moved daisukes.heisenberg matches 1 run scoreboard players operation @s daisukes.heis_gap = #first daisukes.heisenberg
execute if score #moved daisukes.heisenberg matches 1 run scoreboard players operation @s daisukes.heis_wait = #first_wait daisukes.heisenberg

# Still: countdown to the next jump
execute if score #moved daisukes.heisenberg matches 0 run function daisukes:modifiers/heisenberg/still

# Save where they are (if they just jumped, where they arrived) to compare next tick
scoreboard players operation @s daisukes.heis_x = #x daisukes.heisenberg
scoreboard players operation @s daisukes.heis_y = #y daisukes.heisenberg
scoreboard players operation @s daisukes.heis_z = #z daisukes.heisenberg
