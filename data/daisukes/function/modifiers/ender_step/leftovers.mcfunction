# Every second while Ender Step is not active: players who were offline when it ended (or the world closed with the
# modifier active)
execute if data storage daisukes:state {active: ["ender_step"]} run return 0
execute as @a run function daisukes:modifiers/ender_step/restore
