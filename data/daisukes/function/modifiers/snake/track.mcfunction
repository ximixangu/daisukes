# As a player, at their feet: which square they're on and, if they changed column, the tail advances (moved)

# Feet square: a marker at the block corner gives its coordinates (reading them from the player would read all their
# NBT, inventory included). 0.2 higher: standing on soul sand, mud or a path (slightly low blocks), the square is the
# one above, the air, as on a full block
execute positioned ~ ~0.2 ~ align xyz summon minecraft:marker run function daisukes:modifiers/snake/cell
scoreboard players set #dim daisukes.sn 0
execute if dimension minecraft:the_nether run scoreboard players set #dim daisukes.sn 1
execute if dimension minecraft:the_end run scoreboard players set #dim daisukes.sn 2
# Server with Fahare (without Fahare the dimension doesn't exist and the line fails without doing anything)
execute if dimension fahare:overworld run scoreboard players set #dim daisukes.sn 3

# First time (or after dying or being spectator) and dimension change: start here, with no segment
execute unless entity @s[tag=daisukes.sn_on] run return run function daisukes:modifiers/snake/here
execute unless score @s daisukes.sn_dim = #dim daisukes.sn run return run function daisukes:modifiers/snake/here

# Same column (still, turning, jumping in place, pillaring): only the height is kept, which is where the segment will be
# when they leave
execute if score @s daisukes.sn_x = #x daisukes.sn if score @s daisukes.sn_z = #z daisukes.sn run return run scoreboard players operation @s daisukes.sn_y = #y daisukes.sn

function daisukes:modifiers/snake/moved
