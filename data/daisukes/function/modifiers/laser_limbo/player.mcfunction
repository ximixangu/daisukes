# As a player. Countdown to their next laser
scoreboard players remove @s daisukes.laser_cd 1
execute if score @s daisukes.laser_cd matches 1.. run return 0

# If there are enough nearby, or they're not on the ground (jumping, swimming, flying), try again in half a second
scoreboard players set @s daisukes.laser_cd 10
execute store result score #near daisukes.laser if entity @e[type=block_display,tag=daisukes.laser,distance=..24]
execute if score #near daisukes.laser >= #max daisukes.laser run return 0
execute unless predicate daisukes:laser_limbo/ready run return 0

# Due: the next one in 2.5-4.5 s
execute store result score @s daisukes.laser_cd run random value 50..80
function daisukes:modifiers/laser_limbo/spawn
