# Every second while Overcharge is not active: markers, tagged mobs and charged creepers that were in unloaded chunks
execute if data storage daisukes:state {active: ["overcharge"]} run return 0
function daisukes:modifiers/overcharge/clear
