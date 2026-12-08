# Not started (core/lobby): this player can't move or jump, can't reach any block or entity (no head start) and takes
# no damage (Resistance V). Removed by core/unfreeze on start.
# The attribute modifiers are saved on the player: if the datapack is removed while someone is frozen, they must be
# removed by hand (README)
tag @s add daisukes.frozen
attribute @s minecraft:movement_speed modifier add daisukes:freeze -1 add_multiplied_total
attribute @s minecraft:jump_strength modifier add daisukes:freeze -1 add_multiplied_total
attribute @s minecraft:block_interaction_range modifier add daisukes:freeze -1 add_multiplied_total
attribute @s minecraft:entity_interaction_range modifier add daisukes:freeze -1 add_multiplied_total
effect give @s minecraft:resistance infinite 4 true
