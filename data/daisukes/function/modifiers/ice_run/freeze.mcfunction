# Turns the block into ice and adds it to the trail (position, dimension and the tick it must break).
# The dimension is kept because breaking runs from the server (Overworld)
data remove storage daisukes:ice_run new
execute if dimension minecraft:overworld run data modify storage daisukes:ice_run new.dim set value "minecraft:overworld"
execute if dimension minecraft:the_nether run data modify storage daisukes:ice_run new.dim set value "minecraft:the_nether"
execute if dimension minecraft:the_end run data modify storage daisukes:ice_run new.dim set value "minecraft:the_end"
# Overworld of a server with Fahare (without Fahare this line fails and does nothing)
execute if dimension fahare:overworld run data modify storage daisukes:ice_run new.dim set value "fahare:overworld"
execute unless data storage daisukes:ice_run new.dim run return 0

# Packed ice: doesn't melt or turn into water
setblock ~ ~ ~ minecraft:packed_ice

# Temporary marker only to read the block's coordinates: killed this same tick
execute align xyz summon minecraft:marker run function daisukes:modifiers/ice_run/record
