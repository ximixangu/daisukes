# Difficulty phase and how many modifiers come up at the next change. Recalculated every tick; the phase only goes
# up. Depends on the mode chosen in the menu (#mode):
#   1 milestones (Daisuke's): engine/progress/mode_milestones
#   2 over time: #start_count and one more every #every_seconds (engine/progress/mode_time)
#   3 fixed: always #start_count
# Each phase gives a high (#new_top) and a low (#new_low) count: if they differ, they alternate at every change
# (#alternate: 0 high, 1 low; flipped by engine/progress/alternate after each roll and back to 0 on a new phase, so
# every phase starts with the high one). Capped at #max_count (unless 0)
scoreboard players set #new_phase daisukes.math 1
scoreboard players operation #new_top daisukes.math = #start_count daisukes.config
scoreboard players operation #new_low daisukes.math = #start_count daisukes.config
execute if score #mode daisukes.config matches 1 run function daisukes:engine/progress/mode_milestones
execute if score #mode daisukes.config matches 2 run function daisukes:engine/progress/mode_time

execute if score #max_count daisukes.config matches 1.. run scoreboard players operation #new_top daisukes.math < #max_count daisukes.config
execute if score #max_count daisukes.config matches 1.. run scoreboard players operation #new_low daisukes.math < #max_count daisukes.config

# Phase up mid-game: the new phase starts with the high count
execute if score #silent daisukes.math matches 0 if score #new_phase daisukes.math > #current_phase daisukes.engine run scoreboard players set #alternate daisukes.engine 0

# Next change: the high count, or the low one when it's its turn
scoreboard players operation #new_count daisukes.math = #new_top daisukes.math
execute if score #alternate daisukes.engine matches 1 run scoreboard players operation #new_count daisukes.math = #new_low daisukes.math

# If it changed, save it for the next roll
execute unless score #new_count daisukes.math = #current_count daisukes.engine store result storage daisukes:config count int 1 run scoreboard players get #new_count daisukes.math

# Went up mid-game (new phase with a higher count: 1 -> 2-1, 2-1 -> 2, 2 -> 3-2...): notice and, if more must
# come up than are active now, a change in 5 s. If the max keeps it the same, no notice
scoreboard players set #harder daisukes.math 0
execute if score #new_top daisukes.math > #current_top daisukes.engine run scoreboard players set #harder daisukes.math 1
execute if score #new_low daisukes.math > #current_low daisukes.engine run scoreboard players set #harder daisukes.math 1
execute if score #silent daisukes.math matches 0 if score #new_phase daisukes.math > #current_phase daisukes.engine if score #harder daisukes.math matches 1 run function daisukes:engine/progress/phase_up

scoreboard players operation #current_phase daisukes.engine = #new_phase daisukes.math
scoreboard players operation #current_top daisukes.engine = #new_top daisukes.math
scoreboard players operation #current_low daisukes.engine = #new_low daisukes.math
scoreboard players operation #current_count daisukes.engine = #new_count daisukes.math
