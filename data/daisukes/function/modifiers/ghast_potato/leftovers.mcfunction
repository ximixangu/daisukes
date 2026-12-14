# Every second while Ghast Potato is not active: potatoes of players who were offline, or dropped in unloaded chunks
execute if data storage daisukes:state {active: ["ghast_potato"]} run return 0
function daisukes:modifiers/ghast_potato/remove_all
