# Progression text of the milestones mode (settings/summary): the count of each phase, with the extra modifiers at the
# start and the max, as engine/progress/mode_milestones does. Alternating phases show both numbers (2-1).
# Hover: what each phase needs, with the times from core/load
scoreboard players operation #o daisukes.math = #start_count daisukes.config
scoreboard players remove #o daisukes.math 1
data modify storage daisukes:menu steps set value {}

scoreboard players set #n daisukes.math 1
scoreboard players set #t daisukes.math 1
scoreboard players set #l daisukes.math 1
function daisukes:settings/summary_pair
scoreboard players set #n daisukes.math 2
scoreboard players operation #t daisukes.math = #alternate_high daisukes.config
scoreboard players operation #l daisukes.math = #alternate_low daisukes.config
function daisukes:settings/summary_pair
scoreboard players set #n daisukes.math 3
scoreboard players operation #t daisukes.math = #nether_goals_count daisukes.config
scoreboard players operation #l daisukes.math = #nether_goals_count daisukes.config
function daisukes:settings/summary_pair
scoreboard players set #n daisukes.math 4
scoreboard players operation #t daisukes.math = #late_high daisukes.config
scoreboard players operation #l daisukes.math = #late_low daisukes.config
function daisukes:settings/summary_pair
scoreboard players set #n daisukes.math 5
scoreboard players operation #t daisukes.math = #stronghold_count daisukes.config
scoreboard players operation #l daisukes.math = #stronghold_count daisukes.config
function daisukes:settings/summary_pair
scoreboard players set #n daisukes.math 6
scoreboard players operation #t daisukes.math = #end_count daisukes.config
scoreboard players operation #l daisukes.math = #end_count daisukes.config
function daisukes:settings/summary_pair

# Minutes: phase 2 (and the time fallbacks of phases 3 and 4, 4x and 7x that) and phase 4 after phase 3
scoreboard players operation #m daisukes.math = #alternate_seconds daisukes.config
scoreboard players operation #m daisukes.math /= #60 daisukes.math
execute store result storage daisukes:menu steps.t2 int 1 run scoreboard players get #m daisukes.math
scoreboard players operation #m daisukes.math = #alternate_seconds daisukes.config
scoreboard players operation #m daisukes.math *= #2 daisukes.math
scoreboard players operation #m daisukes.math *= #2 daisukes.math
scoreboard players operation #m daisukes.math /= #60 daisukes.math
execute store result storage daisukes:menu steps.t3 int 1 run scoreboard players get #m daisukes.math
scoreboard players operation #m daisukes.math = #late_seconds daisukes.config
scoreboard players operation #m daisukes.math /= #60 daisukes.math
execute store result storage daisukes:menu steps.t4 int 1 run scoreboard players get #m daisukes.math
scoreboard players operation #m daisukes.math = #alternate_seconds daisukes.config
scoreboard players operation #m daisukes.math *= #7 daisukes.math
scoreboard players operation #m daisukes.math /= #60 daisukes.math
execute store result storage daisukes:menu steps.t5 int 1 run scoreboard players get #m daisukes.math

function daisukes:settings/summary_milestones_text with storage daisukes:menu steps
