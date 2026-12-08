# Did the Ender Dragon die? Victory and the challenge stops: nothing else this tick (no change, no modifiers)
function daisukes:victory/watch
execute unless score #engine_active daisukes.engine matches 1 run return 0

# Did a player die? Defeat and the challenge stops (defeat/start), if a death ends the challenge (#death_ends).
# Deaths are reset every tick (core/tick)
execute if score #death_ends daisukes.config matches 1 if entity @a[scores={daisukes.deaths=1..}] run function daisukes:defeat/start
execute unless score #engine_active daisukes.engine matches 1 run return 0

# Pending intro (Start in the menu, /function daisukes:start or daisukes:reset): now
execute if score #intro daisukes.engine matches 1 run function daisukes:engine/intro

scoreboard players add #timer daisukes.timer 1

# Countdown of the last 5 seconds before the change (boss bar and sounds)
function daisukes:engine/countdown/tick

execute if score #timer daisukes.timer >= #timer_threshold daisukes.timer run function daisukes:engine/next

# Progression: more modifiers over time and with the milestones
function daisukes:engine/progress/tick

function daisukes:engine/tick_execute
execute if data storage daisukes:temp display_texts[0] run title @a actionbar {nbt: "display_texts[]", storage: "daisukes:temp", separator: {text: " + ", color: "white", bold: false}, interpret: true}
