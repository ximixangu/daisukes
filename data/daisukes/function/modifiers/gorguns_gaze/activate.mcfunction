scoreboard objectives add daisukes.gorgun dummy
scoreboard objectives add daisukes.petrified dummy

# =====================================================================
#  SETTINGS (in ticks, 20 = 1 s)
# =====================================================================
# Time between gazes for each player: between #wait_min and #wait_min + #wait_spread
scoreboard players set #wait_min daisukes.gorgun 100
scoreboard players set #wait_spread daisukes.gorgun 100
# From the eyes appearing to the blast (time to look away). Min 22: the warning sounds 20 ticks before the blast
scoreboard players set #windup daisukes.gorgun 30
# Time petrified
scoreboard players set #petrify daisukes.gorgun 100
# =====================================================================

# Leftovers from an earlier activation
kill @e[type=minecraft:text_display,tag=daisukes.gorgun_eye]
execute as @a[scores={daisukes.petrified=1..}] run function daisukes:modifiers/gorguns_gaze/stone_end

# First gaze 5 to 6 s after activation (#wait_min + 0..#wait_spread)
execute as @a run function daisukes:modifiers/gorguns_gaze/reset_timer
