# Leaves nothing of the last roll: deactivates the active modifiers and hides the boss bar.
# Used by engine/stop and core/load (when no game carries on)
execute if data storage daisukes:state active[0] run function daisukes:engine/deactivate_execute
data remove storage daisukes:state active
data remove storage daisukes:temp display_texts
data remove storage daisukes:temp chat_texts
bossbar set daisukes:countdown visible false
scoreboard players set #reveal daisukes.timer 0
