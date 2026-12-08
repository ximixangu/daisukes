# Breaks the trail block in its dimension. Returns 0 if the area isn't loaded.
# Only breaks it if it's still ice (if someone mined it and placed another block, it's left alone).
# "destroy" plays the breaking sound and particles; packed ice without silk touch drops nothing
$execute in $(dim) unless loaded $(x) $(y) $(z) run return 0
$execute in $(dim) positioned $(x) $(y) $(z) if block ~ ~ ~ minecraft:packed_ice run setblock ~ ~ ~ minecraft:air destroy
return 1
