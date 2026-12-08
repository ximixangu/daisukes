scoreboard players add #time daisukes.roots 1
execute if score #time daisukes.roots matches 1600 run scoreboard players set #every daisukes.roots 440
execute if score #time daisukes.roots matches 3200 run scoreboard players set #every daisukes.roots 300

# Animations ending (sinking roots, retracting ropes, the intro)
execute as @e[type=minecraft:block_display,tag=daisukes.roots_dying] run function daisukes:modifiers/roots/dying

# Each player: how they move, and their grab (if being grabbed or already tied)
scoreboard players set #busy daisukes.roots 0
execute as @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator] at @s run function daisukes:modifiers/roots/player
# Grabs of someone who's gone (dead, creative, spectator, disconnected): their roots break, and if they're in the game
# (dead, creative...) they're untied now; if disconnected, when they return
execute as @e[type=minecraft:marker,tag=daisukes.roots_center] run function daisukes:modifiers/roots/orphan
execute as @a[tag=daisukes.roots_tied] unless score @s daisukes.roots_z = #time daisukes.roots run function daisukes:modifiers/roots/unbind

# Nobody held: the round ends, and the countdown to the next (which comes for everyone at once)
execute if score #busy daisukes.roots matches 0 if score #round daisukes.roots matches 1 run function daisukes:modifiers/roots/round_end
execute if score #busy daisukes.roots matches 0 run function daisukes:modifiers/roots/idle
