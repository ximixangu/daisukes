# Every second while Broken Legs is not active: players who were offline when it ended
execute if data storage daisukes:state {active: ["broken_legs"]} run return 0
execute as @a run attribute @s minecraft:jump_strength modifier remove daisukes:broken_legs
