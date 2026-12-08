# Every second while Hot Potato is not active: potatoes of players who were offline, or dropped in unloaded chunks
execute if data storage daisukes:state {active: ["cursed_potato"]} run return 0
function daisukes:modifiers/cursed_potato/remove_all
