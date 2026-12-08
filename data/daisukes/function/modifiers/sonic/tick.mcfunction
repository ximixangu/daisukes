# Speed x10 (sprinting, about 56 blocks/s) and climbing full blocks without jumping.
# It used to be "base set 5" (x50): on a server the game flags it as "moved too quickly" and pulls you back endlessly
# (the limit is 10 blocks per tick). Every tick: also for late joiners and respawns
execute as @a run attribute @s minecraft:movement_speed modifier add daisukes:sonic 9 add_multiplied_base
execute as @a run attribute @s minecraft:step_height modifier add daisukes:sonic 0.4 add_value
