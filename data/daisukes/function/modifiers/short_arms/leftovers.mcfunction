# Every second while Short Arms is not active: players who were offline when it ended
execute if data storage daisukes:state {active: ["short_arms"]} run return 0
execute as @a run function daisukes:modifiers/short_arms/restore
