# Every second while Supersonic is not active: players who were offline when it ended
execute if data storage daisukes:state {active: ["sonic"]} run return 0
execute as @a run function daisukes:modifiers/sonic/restore
