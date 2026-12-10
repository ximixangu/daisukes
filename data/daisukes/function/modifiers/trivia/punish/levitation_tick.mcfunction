# As a levitated player, at their feet: one tick less. The first 10 s they float up; then, the first time they touch
# the ground in the next 30 s (on their way down with slow falling), the crash (levitation_land). In water, or still in
# the air, nothing
scoreboard players remove @s daisukes.trivia_lev 1
execute if score @s daisukes.trivia_lev matches 1..599 if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {flags: {is_on_ground: true}}} run return run function daisukes:modifiers/trivia/punish/levitation_land
execute if score @s daisukes.trivia_lev matches ..0 run scoreboard players reset @s daisukes.trivia_lev
