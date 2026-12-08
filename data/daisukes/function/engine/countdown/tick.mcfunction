# Ticks left to the modifier change
scoreboard players operation #left daisukes.timer = #timer_threshold daisukes.timer
scoreboard players operation #left daisukes.timer -= #timer daisukes.timer

# After the change the boss bar shows the new modifiers for 3 seconds, then hides
execute if score #reveal daisukes.timer matches 1 run bossbar set daisukes:countdown visible false
execute if score #reveal daisukes.timer matches 1.. run scoreboard players remove #reveal daisukes.timer 1

# The countdown only acts in the last 5 seconds (100 ticks)
execute unless score #left daisukes.timer matches 1..100 run return 0

# The bar empties smoothly
execute store result bossbar daisukes:countdown value run scoreboard players get #left daisukes.timer

# Every second: number, color and sound
execute if score #left daisukes.timer matches 100 run function daisukes:engine/countdown/5
execute if score #left daisukes.timer matches 80 run function daisukes:engine/countdown/4
execute if score #left daisukes.timer matches 60 run function daisukes:engine/countdown/3
execute if score #left daisukes.timer matches 40 run function daisukes:engine/countdown/2
execute if score #left daisukes.timer matches 20 run function daisukes:engine/countdown/1
