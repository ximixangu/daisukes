# Every second while Broken Legs is not active: players who were offline when it ended
execute if data storage daisukes:state {active: ["no_jump"]} run return 0
execute as @a run attribute @s minecraft:jump_strength modifier remove daisukes:no_jump
