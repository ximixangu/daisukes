# Carries on a started game as it was, WITHOUT intro or new roll: same modifiers and same time to the next change
# (with nobody online time doesn't advance).
# Used by core/load (world reopened or /reload mid-game) and by start after debug/stop
scoreboard players set #engine_active daisukes.engine 1
scoreboard players set #intro daisukes.engine 0

# If the countdown was running, the boss bar comes back (debug/stop hides it; the number didn't change)
scoreboard players operation #left daisukes.timer = #timer_threshold daisukes.timer
scoreboard players operation #left daisukes.timer -= #timer daisukes.timer
execute if score #left daisukes.timer matches 1..100 run bossbar set daisukes:countdown visible true
