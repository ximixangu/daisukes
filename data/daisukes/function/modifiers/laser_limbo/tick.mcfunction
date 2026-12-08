# Difficulty: the longer it lasts, the more lasers at once around each player (3 at first, 4 at 30 s)
scoreboard players add #t daisukes.laser 1
execute if score #t daisukes.laser matches 600 run scoreboard players set @a daisukes.laser_cd 60

# Each player: when due, a laser is born near them
execute as @e[type=player,gamemode=!spectator] at @s run function daisukes:modifiers/laser_limbo/player

# Each laser: moves, glows and checks who crosses it
execute as @e[type=block_display,tag=daisukes.laser] at @s run function daisukes:modifiers/laser_limbo/laser

# Where each player is now (tenths of a block), to know next tick whether a laser crossed them
execute as @e[type=player] store result score @s daisukes.laser_x run data get entity @s Pos[0] 10
execute as @e[type=player] store result score @s daisukes.laser_z run data get entity @s Pos[2] 10
