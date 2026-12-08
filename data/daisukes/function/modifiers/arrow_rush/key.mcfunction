# One key: counts when pressed (not while held). The tag remembers whether it was pressed.
# Pressing more than one in the same tick is a mistake (so mashing them all doesn't work)
$execute unless predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {type_specific: {type: "minecraft:player", input: {$(key): true}}}} run return run tag @s remove daisukes.rush_$(key)
$execute if score @s daisukes.rush_a matches $(n) run scoreboard players set #h daisukes.rush 1
$execute if entity @s[tag=daisukes.rush_$(key)] run return 0
$tag @s add daisukes.rush_$(key)
$execute if score @s daisukes.rush_a matches $(n) if score #p daisukes.rush matches 0 run return run scoreboard players set #p daisukes.rush 2
scoreboard players set #p daisukes.rush 1
