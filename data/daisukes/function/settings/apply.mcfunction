# Engine values from the menu options. Runs on every load and after every change; the engine picks them up on the
# next tick (engine/progress/update_interval and update_count)

# Seconds between modifier changes (engine/progress/update_interval)
execute if score #change_choice daisukes.config matches 1 run scoreboard players set #change_seconds daisukes.config 30
execute if score #change_choice daisukes.config matches 2 run scoreboard players set #change_seconds daisukes.config 45
execute if score #change_choice daisukes.config matches 3 run scoreboard players set #change_seconds daisukes.config 60
execute if score #change_choice daisukes.config matches 4 run scoreboard players set #change_seconds daisukes.config 90
execute if score #change_choice daisukes.config matches 5 run scoreboard players set #change_seconds daisukes.config 120
execute if score #change_choice daisukes.config matches 6 run scoreboard players set #change_seconds daisukes.config 180
execute if score #change_choice daisukes.config matches 7 run scoreboard players set #change_seconds daisukes.config 240
execute if score #change_choice daisukes.config matches 8 run scoreboard players set #change_seconds daisukes.config 300

# In the End: half of that (0 = same as outside)
scoreboard players set #change_seconds_end daisukes.config 0
execute if score #end_fast daisukes.config matches 1 run scoreboard players operation #change_seconds_end daisukes.config = #change_seconds daisukes.config
execute if score #end_fast daisukes.config matches 1 run scoreboard players operation #change_seconds_end daisukes.config /= #2 daisukes.math

# Over time: one more modifier every... (engine/progress/mode_time)
execute if score #every_choice daisukes.config matches 1 run scoreboard players set #every_seconds daisukes.config 600
execute if score #every_choice daisukes.config matches 2 run scoreboard players set #every_seconds daisukes.config 900
execute if score #every_choice daisukes.config matches 3 run scoreboard players set #every_seconds daisukes.config 1200
execute if score #every_choice daisukes.config matches 4 run scoreboard players set #every_seconds daisukes.config 1800
execute if score #every_choice daisukes.config matches 5 run scoreboard players set #every_seconds daisukes.config 2700
execute if score #every_choice daisukes.config matches 6 run scoreboard players set #every_seconds daisukes.config 3600
