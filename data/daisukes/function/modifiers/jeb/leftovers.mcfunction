# Every second while jeb_ is not active: sheep left in unloaded chunks (no TNT)
execute if data storage daisukes:state {active: ["jeb"]} run return 0
kill @e[type=minecraft:sheep,tag=daisukes.jeb_sheep]
