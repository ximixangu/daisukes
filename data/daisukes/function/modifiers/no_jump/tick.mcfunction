# Every tick: also for late joiners and respawns (attribute modifiers are lost on death).
# If they already have it, "modifier add" fails and nothing happens
execute as @a run attribute @s minecraft:jump_strength modifier add daisukes:no_jump -1 add_multiplied_base
