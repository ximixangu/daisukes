# Every second while Vertigo is not active: players who were offline when it ended (they'd keep x4 fall damage
# forever). If they don't have it, the command fails and does nothing
execute if data storage daisukes:state {active: ["vertigo"]} run return 0
execute as @a run attribute @s minecraft:fall_damage_multiplier modifier remove daisukes:vertigo
