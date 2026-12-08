# New change interval (engine/progress/update_interval)
scoreboard players operation #timer_threshold daisukes.timer = #new_threshold daisukes.math

# If the change is already due with the new interval (or the countdown was running), count 5 s again
scoreboard players operation #cap daisukes.math = #timer_threshold daisukes.timer
scoreboard players remove #cap daisukes.math 101
execute if score #timer daisukes.timer > #cap daisukes.math run scoreboard players operation #timer daisukes.timer = #cap daisukes.math

# If the countdown was running and is now far away, hide the boss bar (unless it shows the new modifiers)
execute if score #reveal daisukes.timer matches ..0 run bossbar set daisukes:countdown visible false
