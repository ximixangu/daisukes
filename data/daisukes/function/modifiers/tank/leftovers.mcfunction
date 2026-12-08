# Every second (core/leftovers) while Tanks is not active: mines and turning brakes left behind go
execute if data storage daisukes:state {active: ["tank"]} run return 0
function daisukes:modifiers/tank/clear
