# Challenge intro: the first tick the engine advances with someone online after Start in the menu,
# /function daisukes:start or daisukes:reset (engine/begin). Not on world load or /reload.
# Title with the Ender Dragon's growl; once the title is gone, a 5 s countdown and the first modifier
scoreboard players set #intro daisukes.engine 0

title @a times 5t 3s 2s
title @a subtitle {text: "Daisuke's", color: "dark_red"}
title @a title {text: "Challenge Mode", color: "red"}
execute as @a at @s run playsound minecraft:entity.ender_dragon.growl master @s ~ ~ ~ 1 1

# The title lasts 105 ticks (5 + 60 + 40); the countdown (last 100 ticks) starts right as it ends.
# Recalculated here because a long time may have passed since engine/begin (empty server)
scoreboard players operation #timer daisukes.timer = #timer_threshold daisukes.timer
scoreboard players remove #timer daisukes.timer 206
