# Every second while Junk Magnet is not active: junk of players who were offline, or on the ground in unloaded chunks
execute if data storage daisukes:state {active: ["junk"]} run return 0
function daisukes:modifiers/junk/remove_all
