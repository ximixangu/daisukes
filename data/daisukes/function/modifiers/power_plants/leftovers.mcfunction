# Every second (core/leftovers), if Power Plants is not active: garden creepers and gunpowder grains that were in
# unloaded chunks when it ended
execute if data storage daisukes:state {active: ["power_plants"]} run return 0
function daisukes:modifiers/power_plants/clear
