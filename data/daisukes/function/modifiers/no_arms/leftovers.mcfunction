# Every second while Short Arms is not active: players who were offline when it ended
execute if data storage daisukes:state {active: ["no_arms"]} run return 0
execute as @a run function daisukes:modifiers/no_arms/restore
