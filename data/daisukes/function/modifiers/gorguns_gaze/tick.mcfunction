# Each player's countdown to their next gaze
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/gorguns_gaze/player_tick

# Gaze animations
execute as @e[type=minecraft:text_display,tag=daisukes.gorgun_eye] at @s run function daisukes:modifiers/gorguns_gaze/eye_tick

# Petrified players
execute as @a[scores={daisukes.petrified=1..}] at @s run function daisukes:modifiers/gorguns_gaze/stone_tick
