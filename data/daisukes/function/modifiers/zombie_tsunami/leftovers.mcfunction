# Every second while Zombie Tsunami is not active: the horde that was in unloaded chunks when it ended (clear)
execute if data storage daisukes:state {active: ["zombie_tsunami"]} run return 0
function daisukes:modifiers/zombie_tsunami/clear
