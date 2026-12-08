# Reward of the slimey/land advancement: as a player who just landed from a fall, at that very moment, before the game
# moves them further (the stat is already added): here it's still known what they landed on and whether they held
# sneak. It revokes itself; if Slimey is not active, nothing else
advancement revoke @s only daisukes:slimey/land
execute unless data storage daisukes:state {active: ["slimey"]} run return 0
# No bounce in creative (the game doesn't count the fall)
execute if entity @s[gamemode=creative] run return 0
# On a real slime block the game already bounced them, and on a bed too (a bit less), unless they held sneak: this fall
# isn't Slimey's
execute unless predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {type_specific: {type: "minecraft:player", input: {sneak: true}}}} if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {stepping_on: {block: {blocks: "minecraft:slime_block"}}}} run return run function daisukes:modifiers/slimey/vanilla
execute unless predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {type_specific: {type: "minecraft:player", input: {sneak: true}}}} if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {stepping_on: {block: {blocks: "#minecraft:beds"}}}} run return run function daisukes:modifiers/slimey/vanilla
# The stat counts half the fall on a bed (and nothing under 2 blocks), and 2 blocks more on a dripstone tip: use the
# game's fall (math/fall), not cleared yet. If it's gone (#lo 0), the corrected stat
execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {stepping_on: {block: {blocks: "#minecraft:beds"}}}} run function daisukes:modifiers/slimey/math/fall
execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {stepping_on: {block: {blocks: "#minecraft:beds"}}}} if score #lo daisukes.slimey matches 0 run scoreboard players operation @s daisukes.slimey_cm *= #2 daisukes.slimey
execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {stepping_on: {block: {blocks: "minecraft:pointed_dripstone", state: {vertical_direction: "up", thickness: "tip"}}}}} run function daisukes:modifiers/slimey/math/fall
execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {stepping_on: {block: {blocks: "minecraft:pointed_dripstone", state: {vertical_direction: "up", thickness: "tip"}}}}} if score #lo daisukes.slimey matches 0 run scoreboard players remove @s daisukes.slimey_cm 200
