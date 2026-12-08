# The challenge started (or this player is in creative or spectator): free to move again (core/lobby, core/freeze)
tag @s remove daisukes.frozen
attribute @s minecraft:movement_speed modifier remove daisukes:freeze
attribute @s minecraft:jump_strength modifier remove daisukes:freeze
attribute @s minecraft:block_interaction_range modifier remove daisukes:freeze
attribute @s minecraft:entity_interaction_range modifier remove daisukes:freeze
effect clear @s minecraft:resistance
