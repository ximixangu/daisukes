# Reach 4.5 -> 1.6 (blocks) and 3 -> 1.3 (entities). Every tick: also for late joiners and respawns (with "base set"
# only those present at activation got it). If they already have it, "modifier add" fails and nothing happens
execute as @a run attribute @s minecraft:block_interaction_range modifier add daisukes:short_arms -2.9 add_value
execute as @a run attribute @s minecraft:entity_interaction_range modifier add daisukes:short_arms -1.7 add_value
