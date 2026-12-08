# Milestones mode (Daisuke's), from engine/progress/update_count. Phases (they only go up):
#   1 at the start
#   2 difficulty 2-1: after #alternate_seconds or on entering the Nether
#   3 blaze rod (Into Fire) and piglin trade (as in Oh Shiny), in any order; or at 4x #alternate_seconds
#   4 difficulty 3-2: #late_seconds after phase 3; or at 7x #alternate_seconds
#   5 stronghold (Eye Spy)
#   6 End, dragon fight
# The time triggers need #alternate_seconds above 0 (0 = Nether and goals only).
# The counts in core/load are for 1 modifier at the start (1 · 2-1 · 2 · 3-2 · 3 · 4): more at the start
# (#start_count) adds the same to every phase
scoreboard players operation #phase_ticks daisukes.math = #alternate_seconds daisukes.config
scoreboard players operation #phase_ticks daisukes.math *= #20 daisukes.math
execute if score #alternate_seconds daisukes.config matches 1.. if score #elapsed daisukes.engine >= #phase_ticks daisukes.math run scoreboard players set #new_phase daisukes.math 2
execute if score #nether_reached daisukes.engine matches 1 run scoreboard players set #new_phase daisukes.math 2

scoreboard players operation #phase_ticks daisukes.math = #alternate_seconds daisukes.config
scoreboard players operation #phase_ticks daisukes.math *= #2 daisukes.math
scoreboard players operation #phase_ticks daisukes.math *= #2 daisukes.math
scoreboard players operation #phase_ticks daisukes.math *= #20 daisukes.math
execute if score #alternate_seconds daisukes.config matches 1.. if score #elapsed daisukes.engine >= #phase_ticks daisukes.math run scoreboard players set #new_phase daisukes.math 3
execute if score #nether_goals daisukes.engine matches 1 run scoreboard players set #new_phase daisukes.math 3

scoreboard players operation #phase_ticks daisukes.math = #late_seconds daisukes.config
scoreboard players operation #phase_ticks daisukes.math *= #20 daisukes.math
scoreboard players operation #phase_ticks daisukes.math += #nether_goals_time daisukes.engine
execute if score #nether_goals daisukes.engine matches 1 if score #elapsed daisukes.engine >= #phase_ticks daisukes.math run scoreboard players set #new_phase daisukes.math 4

scoreboard players operation #phase_ticks daisukes.math = #alternate_seconds daisukes.config
scoreboard players operation #phase_ticks daisukes.math *= #7 daisukes.math
scoreboard players operation #phase_ticks daisukes.math *= #20 daisukes.math
execute if score #alternate_seconds daisukes.config matches 1.. if score #elapsed daisukes.engine >= #phase_ticks daisukes.math run scoreboard players set #new_phase daisukes.math 4

execute if score #stronghold_reached daisukes.engine matches 1 run scoreboard players set #new_phase daisukes.math 5

execute if score #end_reached daisukes.engine matches 1 run scoreboard players set #new_phase daisukes.math 6

# Counts of the phase (high and low)
scoreboard players set #new_top daisukes.math 1
scoreboard players set #new_low daisukes.math 1
execute if score #new_phase daisukes.math matches 2 run scoreboard players operation #new_top daisukes.math = #alternate_high daisukes.config
execute if score #new_phase daisukes.math matches 2 run scoreboard players operation #new_low daisukes.math = #alternate_low daisukes.config
execute if score #new_phase daisukes.math matches 3 run scoreboard players operation #new_top daisukes.math = #nether_goals_count daisukes.config
execute if score #new_phase daisukes.math matches 3 run scoreboard players operation #new_low daisukes.math = #nether_goals_count daisukes.config
execute if score #new_phase daisukes.math matches 4 run scoreboard players operation #new_top daisukes.math = #late_high daisukes.config
execute if score #new_phase daisukes.math matches 4 run scoreboard players operation #new_low daisukes.math = #late_low daisukes.config
execute if score #new_phase daisukes.math matches 5 run scoreboard players operation #new_top daisukes.math = #stronghold_count daisukes.config
execute if score #new_phase daisukes.math matches 5 run scoreboard players operation #new_low daisukes.math = #stronghold_count daisukes.config
execute if score #new_phase daisukes.math matches 6 run scoreboard players operation #new_top daisukes.math = #end_count daisukes.config
execute if score #new_phase daisukes.math matches 6 run scoreboard players operation #new_low daisukes.math = #end_count daisukes.config

# Extra modifiers at the start
scoreboard players operation #offset daisukes.math = #start_count daisukes.config
scoreboard players remove #offset daisukes.math 1
scoreboard players operation #new_top daisukes.math += #offset daisukes.math
scoreboard players operation #new_low daisukes.math += #offset daisukes.math
