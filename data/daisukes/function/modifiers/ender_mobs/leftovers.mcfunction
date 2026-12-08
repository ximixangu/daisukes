# Every second (core/leftovers) while Ender Mobs is not active: tags of mobs that were in unloaded chunks when it was
# deactivated
execute if data storage daisukes:state {active: ["ender_mobs"]} run return 0
function daisukes:modifiers/ender_mobs/clear
