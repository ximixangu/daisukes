# Interval and number of modifiers from the settings and the state, without notices.
# Used by core/load, engine/begin and menu/settings/changed
scoreboard players set #silent daisukes.math 1
scoreboard players set #current_count daisukes.engine -1
scoreboard players set #current_phase daisukes.engine -1
scoreboard players set #current_top daisukes.engine -1
scoreboard players set #current_low daisukes.engine -1
function daisukes:engine/progress/update_interval
function daisukes:engine/progress/update_count
scoreboard players set #silent daisukes.math 0
