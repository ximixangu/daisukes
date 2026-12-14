# Every second while jeb_ is not active: sheep left in unloaded chunks (no TNT, and no slimes from Slimey's Oozing)
execute if data storage daisukes:state {active: ["jeb"]} run return 0
effect clear @e[type=minecraft:sheep,tag=daisukes.jeb_sheep] minecraft:oozing
kill @e[type=minecraft:sheep,tag=daisukes.jeb_sheep]
