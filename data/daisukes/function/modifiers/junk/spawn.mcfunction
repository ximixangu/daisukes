# At the chosen spot, at the player's feet height. If there's a block (a slope, a wall...), 1 or 2 blocks higher; if it
# doesn't fit either, nothing this time
execute if block ~ ~ ~ #minecraft:replaceable run return run function daisukes:modifiers/junk/summon
execute positioned ~ ~1 ~ if block ~ ~ ~ #minecraft:replaceable run return run function daisukes:modifiers/junk/summon
execute positioned ~ ~2 ~ if block ~ ~ ~ #minecraft:replaceable run function daisukes:modifiers/junk/summon
