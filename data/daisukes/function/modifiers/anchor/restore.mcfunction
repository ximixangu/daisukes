# As a player who was chained (also if they died or return from being offline): everything as before, and a gentle
# descent
attribute @s minecraft:gravity modifier remove daisukes:anchor
attribute @s minecraft:block_interaction_range modifier remove daisukes:anchor
attribute @s minecraft:entity_interaction_range modifier remove daisukes:anchor
effect give @s minecraft:slow_falling 5 0 true
tag @s remove daisukes.anchor_p
tag @s remove daisukes.anchor_m
scoreboard players reset @s daisukes.anchor
