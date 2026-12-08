# As a player, from the laser (its position and rotation). Did they cross it this tick?
# No previous position yet (just joined): doesn't count
execute unless score @s daisukes.laser_x = @s daisukes.laser_x run return 0
execute if score #axis daisukes.laser matches 0 store result score #p1 daisukes.laser run data get entity @s Pos[2] 10
execute if score #axis daisukes.laser matches 0 run scoreboard players operation #p0 daisukes.laser = @s daisukes.laser_z
execute if score #axis daisukes.laser matches 1 store result score #p1 daisukes.laser run data get entity @s Pos[0] 10
execute if score #axis daisukes.laser matches 1 run scoreboard players operation #p0 daisukes.laser = @s daisukes.laser_x

# More than 1.5 blocks in a tick (teleport, respawn, pearl...): doesn't count
scoreboard players operation #move daisukes.laser = #p1 daisukes.laser
scoreboard players operation #move daisukes.laser -= #p0 daisukes.laser
execute unless score #move daisukes.laser matches -15..15 run return 0

# In front of or behind the beam, before and now. If the side didn't change, they didn't cross it
scoreboard players operation #p0 daisukes.laser -= #b0 daisukes.laser
scoreboard players operation #p1 daisukes.laser -= #b1 daisukes.laser
execute if score #p0 daisukes.laser matches 1.. if score #p1 daisukes.laser matches 1.. run return 0
execute if score #p0 daisukes.laser matches ..0 if score #p1 daisukes.laser matches ..0 run return 0

# They crossed it. Does it go through the body? Beam height above the feet (#rel) between 0 and the player's height:
# 1.8 standing, 1.5 sneaking, 0.6 swimming
execute store result score #y daisukes.laser run data get entity @s Pos[1] 10
scoreboard players operation #rel daisukes.laser = #h daisukes.laser
scoreboard players operation #rel daisukes.laser -= #y daisukes.laser
scoreboard players set #tall daisukes.laser 18
execute if predicate daisukes:laser_limbo/sneaking run scoreboard players set #tall daisukes.laser 15
execute if predicate daisukes:laser_limbo/swimming run scoreboard players set #tall daisukes.laser 6
execute if score #rel daisukes.laser matches 1.. if score #rel daisukes.laser < #tall daisukes.laser run return run function daisukes:modifiers/laser_limbo/hit

# They dodged it (and it passed close): reward
execute if score #rel daisukes.laser matches -20..30 run function daisukes:modifiers/laser_limbo/dodge
