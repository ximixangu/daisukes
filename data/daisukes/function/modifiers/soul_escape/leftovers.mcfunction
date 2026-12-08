# Every second while Soul Escape is not active: markers, souls and tagged mobs that were in unloaded chunks
execute if data storage daisukes:state {active: ["soul_escape"]} run return 0
function daisukes:modifiers/soul_escape/clear
