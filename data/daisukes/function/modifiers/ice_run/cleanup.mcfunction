# (in case it comes from a world with the old version, where it didn't exist yet)
scoreboard objectives add daisukes.ice_run dummy

# Breaks every trail block left.
# The ones in unloaded areas can't be touched: they're kept and will break the next time the modifier is active and the
# area loads
data modify storage daisukes:ice_run kept set value []
execute if data storage daisukes:ice_run trail[0] run function daisukes:modifiers/ice_run/cleanup_loop
data modify storage daisukes:ice_run trail set from storage daisukes:ice_run kept
data remove storage daisukes:ice_run kept
data remove storage daisukes:ice_run new
data remove storage daisukes:ice_run pos

# No marker of the modifier stays in the world (temporary ones are killed right away; this is just in case)
kill @e[type=minecraft:marker,tag=daisukes.ice_run]

# Leftovers from the old version (crystal + markers that weren't removed)
data remove storage daisukes:data GlassQueue
