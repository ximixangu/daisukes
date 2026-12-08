# Starts the challenge with the intro (first start of a game: Start in the menu, /function daisukes:start or reset).
# Once someone is online the Challenge Mode title comes up (engine/intro), then a 5 s countdown and the first modifier.
# The first change comes when the title is gone (105 ticks) and the countdown is over (100 ticks)
function daisukes:engine/progress/recalc

# Goals reached before the start don't count (blaze rod, piglin trade and stronghold)
advancement revoke @a only daisukes:progress/blaze_rod
advancement revoke @a only daisukes:progress/piglin_trade
advancement revoke @a only daisukes:progress/stronghold

# Every game starts in the morning
function daisukes:util/in_worlds {cmd: "time set day"}

scoreboard players set #engine_active daisukes.engine 1
scoreboard players set #intro daisukes.engine 1
data modify storage daisukes:temp countdown_label set value "Challenge starts in "
scoreboard players operation #timer daisukes.timer = #timer_threshold daisukes.timer
scoreboard players remove #timer daisukes.timer 206
