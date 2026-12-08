# Jumps to the next modifier change: the 5 s countdown starts now (also if the intro was pending)
# /function daisukes:debug/skip
scoreboard players set #intro daisukes.engine 0
scoreboard players operation #timer daisukes.timer = #timer_threshold daisukes.timer
scoreboard players remove #timer daisukes.timer 101
