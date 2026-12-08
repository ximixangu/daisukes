# Every second (core/leftovers) while Spooky is not active: returning pumpkins (players who were offline, items in
# unloaded chunks) and mobs that were in unloaded chunks, which become visible again
execute if data storage daisukes:state {active: ["spooky"]} run return 0
function daisukes:modifiers/spooky/clear
